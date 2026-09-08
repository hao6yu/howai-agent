import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../models/profile.dart';
import '../models/chat_message.dart';
import '../models/knowledge_item.dart';
import '../models/knowledge_source.dart';
import '../models/knowledge_source_chunk.dart';
import 'sync_service.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  static Database? _database;
  static const _legacyDatabaseName = 'haogpt.db';
  static const _legacyDatabaseOwnerKey = 'legacy_database_claimed_by';
  static const _uuid = Uuid();
  String _databaseName = _legacyDatabaseName;
  String? _activeAccountId;
  Future<void> _accountSwitch = Future<void>.value();

  // Lazy initialization for sync service to avoid circular dependencies
  SyncService? _syncService;
  SyncService get syncService {
    _syncService ??= SyncService();
    return _syncService!;
  }

  factory DatabaseService() => _instance;

  DatabaseService._internal();

  /// Test-only seam: injects an already-opened database (for example one
  /// created by `sqflite_common_ffi`) so SQL behaviour such as message
  /// deletion can be exercised without platform plugin setup. Passing null
  /// clears the injected database.
  @visibleForTesting
  static void setDatabaseForTesting(Database? db) {
    _database = db;
  }

  String? get activeAccountId => _activeAccountId;

  /// Switches SQLite storage to an account-specific file.
  ///
  /// The original local database is claimed by the first recoverable account
  /// so existing users keep their history during the 2.0.1 upgrade. Later
  /// accounts get independent files and can never see another account's rows.
  Future<void> activateAccount(String? accountId) {
    final operation = _accountSwitch.then((_) => _activateAccount(accountId));
    _accountSwitch = operation.then<void>(
      (_) {},
      onError: (Object _, StackTrace __) {},
    );
    return operation;
  }

  Future<void> _activateAccount(String? accountId) async {
    final normalized = accountId?.trim();
    final nextAccountId = normalized == null || normalized.isEmpty
        ? null
        : normalized;
    final nextDatabaseName = databaseNameForAccount(nextAccountId);

    if (_activeAccountId == nextAccountId &&
        _databaseName == nextDatabaseName) {
      return;
    }

    if (_database != null) {
      await _database!.close();
      _database = null;
    }

    if (nextAccountId != null) {
      final databasesPath = await getDatabasesPath();
      final legacyPath = join(databasesPath, _legacyDatabaseName);
      final nextPath = join(databasesPath, nextDatabaseName);
      final nextFile = File(nextPath);
      final legacyFile = File(legacyPath);
      final preferences = await SharedPreferences.getInstance();
      final claimedBy = preferences.getString(_legacyDatabaseOwnerKey);

      if (!await nextFile.exists() &&
          await legacyFile.exists() &&
          claimedBy == null) {
        await legacyFile.rename(nextPath);
        await preferences.setString(_legacyDatabaseOwnerKey, nextAccountId);
      }
    }

    _activeAccountId = nextAccountId;
    _databaseName = nextDatabaseName;
    _database = await _initDatabase();
  }

  @visibleForTesting
  static String databaseNameForAccount(String? accountId) {
    if (accountId == null || accountId.isEmpty) return _legacyDatabaseName;
    final uuidPattern = RegExp(
      r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-5][0-9a-fA-F]{3}-'
      r'[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}$',
    );
    if (!uuidPattern.hasMatch(accountId)) {
      throw FormatException('Invalid account identifier');
    }
    return 'haogpt_account_$accountId.db';
  }

  Future<Database> get database async {
    await _accountSwitch;
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), _databaseName);
    final db = await openDatabase(
      path,
      version: 23,
      onCreate: _createDb,
      onUpgrade: _onUpgrade,
      onConfigure: (db) async {
        // Only set basic configuration that's safe during onConfigure
        await db.execute('PRAGMA foreign_keys = ON');
      },
    );

    // Apply performance optimizations after database is fully opened
    await _optimizeDatabase(db);
    return db;
  }

  // Apply database performance optimizations safely after opening
  Future<void> _optimizeDatabase(Database db) async {
    try {
      // Optimize SQLite settings for performance
      await db.execute(
        'PRAGMA synchronous = NORMAL',
      ); // Balance safety/performance
      await db.execute('PRAGMA cache_size = 10000'); // 40MB cache
      await db.execute(
        'PRAGMA temp_store = MEMORY',
      ); // Keep temp tables in memory

      // Try WAL mode, but handle gracefully if not supported
      try {
        await db.execute('PRAGMA journal_mode = WAL'); // Write-Ahead Logging
      } catch (e) {
        // WAL mode might not be supported on all platforms, use default mode
        print(
          '[DatabaseService] WAL mode not supported, using default journal mode',
        );
      }
    } catch (e) {
      // If any optimization fails, log but don't crash
      print('[DatabaseService] Some database optimizations failed: $e');
    }
  }

  Future<void> _createDb(Database db, int version) async {
    await db.execute('''
      CREATE TABLE profiles(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        client_id TEXT,
        name TEXT NOT NULL,
        createdAt TEXT,
        characteristics TEXT,
        preferences TEXT,
        avatarPath TEXT
      )
    ''');

    await _createSyncOutboxTable(db);
    await _createSyncOutboxQuarantineTable(db);
    await _createMessageDeletionTombstonesTable(db);

    // Create conversations table
    await db.execute('''
      CREATE TABLE IF NOT EXISTS conversations(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        client_id TEXT,
        title TEXT,
        is_pinned INTEGER DEFAULT 0,
        created_at TEXT,
        updated_at TEXT,
        archived_at TEXT,
        deleted_at TEXT,
        profile_id INTEGER
      )
    ''');

    // Create chat_messages table
    await _createChatMessagesTable(db);

    // Create ai_personalities table
    await _createAIPersonalitiesTable(db);

    // Create content_reports table
    await _createContentReportsTable(db);

    // Create knowledge_items table
    await _createKnowledgeItemsTable(db);
    await _createKnowledgeSourcesTables(db);
    await _ensureSyncIdentityIndexes(db);

    // Preload default profiles
    await _preloadDefaultProfiles(db);
  }

  Future<void> _preloadDefaultProfiles(Database db) async {
    // Check if profiles already exist
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM profiles'),
    );
    if (count == 0) {
      // Add User's profile
      await db.insert('profiles', {
        'name': 'User',
        'createdAt': DateTime.now().toIso8601String(),
        'characteristics': '{}',
        'preferences': '{}',
        'avatarPath': '',
      });
    }
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 6) {
      await _safeAddColumn(
        db,
        table: 'chat_messages',
        column: 'image_paths',
        definition: 'TEXT',
      );
    }

    if (oldVersion < 7) {
      try {
        await db.execute(
          'ALTER TABLE chat_messages ADD COLUMN is_welcome_message INTEGER DEFAULT 0',
        );
        // print('Added is_welcome_message column to chat_messages table');
      } catch (e) {
        // print('Error adding is_welcome_message column: $e');
      }
    }

    // Add conversations and conversation_id for multi-convo support
    if (oldVersion < 8) {
      try {
        // 1. Create conversations table
        await db.execute('''
          CREATE TABLE IF NOT EXISTS conversations(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            is_pinned INTEGER DEFAULT 0,
            created_at TEXT,
            updated_at TEXT,
            profile_id INTEGER
          )
        ''');

        // 2. Add conversation_id to chat_messages
        await _safeAddColumn(
          db,
          table: 'chat_messages',
          column: 'conversation_id',
          definition: 'INTEGER',
        );

        // 3. For each profile, create a default conversation and update messages
        final profiles = await db.query('profiles');
        for (final profile in profiles) {
          final convId = await db.insert('conversations', {
            'title': 'First Conversation',
            'is_pinned': 0,
            'created_at': DateTime.now().toIso8601String(),
            'updated_at': DateTime.now().toIso8601String(),
            'profile_id': profile['id'],
          });
          await db.update(
            'chat_messages',
            {'conversation_id': convId},
            where:
                'profile_id = ? AND (conversation_id IS NULL OR conversation_id = 0)',
            whereArgs: [profile['id']],
          );
        }
      } catch (e) {
        // Keep startup resilient even if legacy conversation migration fails.
        print('[DatabaseService] Legacy conversation migration skipped: $e');
      }
    }

    // Add file_paths column for file attachments support
    if (oldVersion < 9) {
      try {
        await db.execute(
          'ALTER TABLE chat_messages ADD COLUMN file_paths TEXT',
        );
        // print('Added file_paths column to chat_messages table');
      } catch (e) {
        // print('Error adding file_paths column: $e');
      }
    }

    // Add location_results column for local discovery feature
    if (oldVersion < 10) {
      try {
        await db.execute(
          'ALTER TABLE chat_messages ADD COLUMN location_results TEXT',
        );
        // print('Added location_results column to chat_messages table');
      } catch (e) {
        // print('Error adding location_results column: $e');
      }
    }

    // Add message_type column for review request messages
    if (oldVersion < 11) {
      try {
        await db.execute(
          'ALTER TABLE chat_messages ADD COLUMN message_type INTEGER DEFAULT 0',
        );
        // print('Added message_type column to chat_messages table');
      } catch (e) {
        // print('Error adding message_type column: $e');
      }
    }

    // Add ai_personalities table
    if (oldVersion < 12) {
      try {
        await _createAIPersonalitiesTable(db);
        // print('Added ai_personalities table');
      } catch (e) {
        // print('Error adding ai_personalities table: $e');
      }
    }

    // Add avatar_path column to ai_personalities table
    if (oldVersion < 13) {
      try {
        await db.execute(
          'ALTER TABLE ai_personalities ADD COLUMN avatar_path TEXT',
        );
        // print('Added avatar_path column to ai_personalities table');
      } catch (e) {
        // print('Error adding avatar_path column to ai_personalities table: $e');
      }
    }

    // Add content_reports table for AI content reporting feature
    if (oldVersion < 14) {
      try {
        await _createContentReportsTable(db);
        // print('Added content_reports table');
      } catch (e) {
        // print('Error adding content_reports table: $e');
      }
    }

    // Add image_urls column for Supabase cloud storage URLs
    if (oldVersion < 15) {
      try {
        await db.execute(
          'ALTER TABLE chat_messages ADD COLUMN image_urls TEXT',
        );
        // print('Added image_urls column to chat_messages table');
      } catch (e) {
        // print('Error adding image_urls column: $e');
      }
    }

    if (oldVersion < 16) {
      try {
        await _createKnowledgeItemsTable(db);
      } catch (e) {
        // print('Error adding knowledge_items table: $e');
      }
    }

    if (oldVersion < 17) {
      try {
        await _createKnowledgeSourcesTables(db);
      } catch (e) {
        // print('Error adding knowledge source tables: $e');
      }
    }

    // Add voice call sessions table for usage tracking
    if (oldVersion < 18) {
      try {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS voice_call_sessions(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            profile_id INTEGER NOT NULL,
            started_at TEXT NOT NULL,
            ended_at TEXT,
            duration_seconds INTEGER NOT NULL DEFAULT 0,
            is_premium INTEGER NOT NULL DEFAULT 0,
            end_reason TEXT,
            FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE
          )
        ''');
        await db.execute('''
          CREATE INDEX IF NOT EXISTS idx_voice_call_sessions_profile_started
          ON voice_call_sessions(profile_id, started_at)
        ''');
      } catch (e) {
        // print('Error creating voice_call_sessions table: $e');
      }
    }

    if (oldVersion < 19) {
      await _safeAddColumn(
        db,
        table: 'conversations',
        column: 'archived_at',
        definition: 'TEXT',
      );
    }

    if (oldVersion < 20) {
      await _safeAddColumn(
        db,
        table: 'knowledge_items',
        column: 'cloud_id',
        definition: 'TEXT',
      );
      await _safeAddColumn(
        db,
        table: 'knowledge_items',
        column: 'source_type',
        definition: "TEXT NOT NULL DEFAULT 'manual'",
      );
      await db.execute('''
        CREATE UNIQUE INDEX IF NOT EXISTS idx_knowledge_items_cloud_id
        ON knowledge_items(cloud_id)
        WHERE cloud_id IS NOT NULL
      ''');
    }

    if (oldVersion < 21) {
      await _safeAddColumn(
        db,
        table: 'profiles',
        column: 'client_id',
        definition: 'TEXT',
      );
      await _safeAddColumn(
        db,
        table: 'conversations',
        column: 'client_id',
        definition: 'TEXT',
      );
      await _safeAddColumn(
        db,
        table: 'chat_messages',
        column: 'client_id',
        definition: 'TEXT',
      );
      await _createSyncOutboxTable(db);
      await _ensureSyncIdentityIndexes(db);
    }

    if (oldVersion < 22) {
      await _safeAddColumn(
        db,
        table: 'conversations',
        column: 'deleted_at',
        definition: 'TEXT',
      );
      await _createSyncOutboxQuarantineTable(db);
      await db.execute('''
        CREATE INDEX IF NOT EXISTS idx_conversations_deleted_at
        ON conversations(deleted_at)
      ''');
    }

    if (oldVersion < 23) {
      await _createMessageDeletionTombstonesTable(db);
    }

    // Add avatarPath and createdAt columns if missing
    final columns = await db.rawQuery("PRAGMA table_info(profiles)");
    final hasAvatarPath = columns.any((col) => col['name'] == 'avatarPath');
    final hasCreatedAt = columns.any((col) => col['name'] == 'createdAt');
    if (!hasAvatarPath) {
      await _safeAddColumn(
        db,
        table: 'profiles',
        column: 'avatarPath',
        definition: 'TEXT',
      );
    }
    if (!hasCreatedAt) {
      await _safeAddColumn(
        db,
        table: 'profiles',
        column: 'createdAt',
        definition: 'TEXT',
      );
    }
  }

  Future<bool> _columnExists(Database db, String table, String column) async {
    final result = await db.rawQuery("PRAGMA table_info($table)");
    return result.any((row) => row['name'] == column);
  }

  Future<void> _safeAddColumn(
    Database db, {
    required String table,
    required String column,
    required String definition,
  }) async {
    try {
      final exists = await _columnExists(db, table, column);
      if (exists) return;
      await db.execute('ALTER TABLE $table ADD COLUMN $column $definition');
    } catch (e) {
      // Never crash app startup due to additive migration mismatch.
      print('[DatabaseService] Safe add column skipped for $table.$column: $e');
    }
  }

  // Helper method to create chat_messages table
  Future<void> _createChatMessagesTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS chat_messages(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        client_id TEXT,
        message TEXT NOT NULL,
        is_user_message INTEGER NOT NULL,
        audio_path TEXT,
        timestamp TEXT NOT NULL,
        profile_id INTEGER,
        image_paths TEXT,
        image_urls TEXT,
        file_paths TEXT,
        is_welcome_message INTEGER DEFAULT 0,
        conversation_id INTEGER,
        location_results TEXT,
        message_type INTEGER DEFAULT 0,
        FOREIGN KEY (profile_id) REFERENCES profiles (id),
        FOREIGN KEY (conversation_id) REFERENCES conversations (id)
      )
    ''');
    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_chat_messages_profile_conversation_timestamp
      ON chat_messages(profile_id, conversation_id, timestamp DESC)
    ''');
  }

  Future<void> _createSyncOutboxTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS sync_outbox(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        entity_type TEXT NOT NULL,
        operation TEXT NOT NULL,
        local_id INTEGER NOT NULL,
        attempts INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL,
        next_attempt_at TEXT,
        last_error TEXT,
        UNIQUE(entity_type, operation, local_id)
      )
    ''');
    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_sync_outbox_due
      ON sync_outbox(next_attempt_at, created_at)
    ''');
  }

  Future<void> _createSyncOutboxQuarantineTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS sync_outbox_quarantine(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        source_outbox_id INTEGER NOT NULL UNIQUE,
        entity_type TEXT NOT NULL,
        operation TEXT NOT NULL,
        local_id INTEGER NOT NULL,
        attempts INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL,
        last_error TEXT,
        quarantined_at TEXT NOT NULL,
        reason TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_sync_outbox_quarantine_created
      ON sync_outbox_quarantine(quarantined_at DESC)
    ''');
  }

  /// Durable record of user-initiated message deletions (schema v23).
  ///
  /// Deletion semantics for messages, introduced with the 2.0.7 hotfix:
  /// - A delete is recorded here before the local row goes away, keyed by
  ///   the message's `client_id` (its cross-device identity), with the
  ///   server UUID when this device already knows it.
  /// - The pull/merge path skips any remote message present in this table,
  ///   so a deleted message can never resurrect on this device.
  /// - While a record exists, the server copy is not yet confirmed gone;
  ///   the sync worker retries a remote hard delete (which requires the
  ///   owner-delete RLS policy, migration 20260907000000). A record is
  ///   cleared only once the remote row is confirmed absent.
  ///
  /// Replaces the pre-2.0.7 behaviour where a local delete was invisible to
  /// sync: the row vanished locally, stayed live on the server, and the
  /// next merge re-downloaded it.
  Future<void> _createMessageDeletionTombstonesTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS message_deletion_tombstones(
        client_id TEXT PRIMARY KEY,
        server_id TEXT,
        deleted_at TEXT NOT NULL
      )
    ''');
  }

  Future<void> _ensureSyncIdentityIndexes(Database db) async {
    await db.execute('''
      CREATE UNIQUE INDEX IF NOT EXISTS idx_profiles_client_id
      ON profiles(client_id)
      WHERE client_id IS NOT NULL
    ''');
    await db.execute('''
      CREATE UNIQUE INDEX IF NOT EXISTS idx_conversations_client_id
      ON conversations(client_id)
      WHERE client_id IS NOT NULL
    ''');
    await db.execute('''
      CREATE UNIQUE INDEX IF NOT EXISTS idx_chat_messages_client_id
      ON chat_messages(client_id)
      WHERE client_id IS NOT NULL
    ''');
    if (await _columnExists(db, 'conversations', 'deleted_at')) {
      await db.execute('''
        CREATE INDEX IF NOT EXISTS idx_conversations_deleted_at
        ON conversations(deleted_at)
      ''');
    }
  }

  // Helper method to create ai_personalities table
  Future<void> _createAIPersonalitiesTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS ai_personalities(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        profile_id INTEGER NOT NULL,
        ai_name TEXT NOT NULL,
        gender TEXT NOT NULL DEFAULT 'neutral',
        age INTEGER NOT NULL DEFAULT 25,
        personality TEXT NOT NULL DEFAULT 'friendly',
        communication_style TEXT NOT NULL DEFAULT 'casual',
        expertise TEXT NOT NULL DEFAULT 'general',
        humor_level TEXT NOT NULL DEFAULT 'moderate',
        response_length TEXT NOT NULL DEFAULT 'moderate',
        interests TEXT NOT NULL DEFAULT '',
        background_story TEXT NOT NULL DEFAULT '',
        avatar_path TEXT,
        is_active INTEGER NOT NULL DEFAULT 1,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE
      )
    ''');
  }

  // Helper method to create content_reports table
  Future<void> _createContentReportsTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS content_reports(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        message_id INTEGER NOT NULL,
        report_reason TEXT NOT NULL,
        report_description TEXT,
        created_at TEXT NOT NULL,
        is_resolved INTEGER DEFAULT 0,
        resolution_action TEXT,
        FOREIGN KEY (message_id) REFERENCES chat_messages (id) ON DELETE CASCADE
      )
    ''');
  }

  Future<void> _createKnowledgeItemsTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS knowledge_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        profile_id INTEGER NOT NULL,
        conversation_id INTEGER,
        source_message_id INTEGER,
        cloud_id TEXT,
        source_type TEXT NOT NULL DEFAULT 'manual',
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        memory_type TEXT NOT NULL,
        tags_json TEXT,
        is_pinned INTEGER NOT NULL DEFAULT 0,
        is_active INTEGER NOT NULL DEFAULT 1,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE,
        FOREIGN KEY (conversation_id) REFERENCES conversations (id) ON DELETE SET NULL,
        FOREIGN KEY (source_message_id) REFERENCES chat_messages (id) ON DELETE SET NULL
      )
    ''');

    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_knowledge_items_profile_active
      ON knowledge_items(profile_id, is_active, updated_at)
    ''');

    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_knowledge_items_profile_type
      ON knowledge_items(profile_id, memory_type)
    ''');
    await db.execute('''
      CREATE UNIQUE INDEX IF NOT EXISTS idx_knowledge_items_cloud_id
      ON knowledge_items(cloud_id)
      WHERE cloud_id IS NOT NULL
    ''');
  }

  Future<void> _createKnowledgeSourcesTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS knowledge_sources(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        profile_id INTEGER NOT NULL,
        knowledge_item_id INTEGER,
        source_type TEXT NOT NULL,
        display_name TEXT NOT NULL,
        mime_type TEXT,
        file_extension TEXT,
        file_size_bytes INTEGER,
        local_uri TEXT,
        storage_key TEXT,
        sha256 TEXT,
        extraction_status TEXT NOT NULL DEFAULT 'pending',
        extraction_error TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE,
        FOREIGN KEY (knowledge_item_id) REFERENCES knowledge_items (id) ON DELETE SET NULL
      )
    ''');

    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_knowledge_sources_profile_updated
      ON knowledge_sources(profile_id, updated_at DESC)
    ''');

    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_knowledge_sources_item
      ON knowledge_sources(knowledge_item_id)
    ''');

    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_knowledge_sources_sha256
      ON knowledge_sources(sha256)
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS knowledge_source_chunks(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        source_id INTEGER NOT NULL,
        profile_id INTEGER NOT NULL,
        chunk_index INTEGER NOT NULL,
        content TEXT NOT NULL,
        content_hash TEXT,
        token_estimate INTEGER,
        metadata_json TEXT,
        created_at TEXT NOT NULL,
        FOREIGN KEY (source_id) REFERENCES knowledge_sources (id) ON DELETE CASCADE,
        FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_knowledge_chunks_source_index
      ON knowledge_source_chunks(source_id, chunk_index)
    ''');

    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_knowledge_chunks_profile_created
      ON knowledge_source_chunks(profile_id, created_at DESC)
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS knowledge_item_sources(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        knowledge_item_id INTEGER NOT NULL,
        source_id INTEGER NOT NULL,
        created_at TEXT NOT NULL,
        FOREIGN KEY (knowledge_item_id) REFERENCES knowledge_items (id) ON DELETE CASCADE,
        FOREIGN KEY (source_id) REFERENCES knowledge_sources (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE UNIQUE INDEX IF NOT EXISTS idx_knowledge_item_sources_unique
      ON knowledge_item_sources(knowledge_item_id, source_id)
    ''');

    // Voice call usage tracking
    await db.execute('''
      CREATE TABLE IF NOT EXISTS voice_call_sessions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        profile_id INTEGER NOT NULL,
        started_at TEXT NOT NULL,
        ended_at TEXT,
        duration_seconds INTEGER NOT NULL DEFAULT 0,
        is_premium INTEGER NOT NULL DEFAULT 0,
        end_reason TEXT,
        FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_voice_call_sessions_profile_started
      ON voice_call_sessions(profile_id, started_at)
    ''');
  }

  // Profile CRUD operations
  Future<int> insertProfile(Profile profile) async {
    final db = await database;
    final map = profile
        .copyWith(clientId: profile.clientId ?? _uuid.v4())
        .toMap();
    map['characteristics'] = jsonEncode(map['characteristics']);
    map['preferences'] = jsonEncode(map['preferences']);
    return await db.insert('profiles', map);
  }

  Future<List<Profile>> getProfiles() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('profiles');
    return List.generate(maps.length, (i) {
      final map = Map<String, dynamic>.from(maps[i]);
      map['characteristics'] = jsonDecode(map['characteristics'] ?? '{}');
      map['preferences'] = jsonDecode(map['preferences'] ?? '{}');
      return Profile.fromMap(map);
    });
  }

  Future<Profile?> getProfile(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'profiles',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;

    final map = Map<String, dynamic>.from(maps.first);
    map['characteristics'] = jsonDecode(map['characteristics'] ?? '{}');
    map['preferences'] = jsonDecode(map['preferences'] ?? '{}');
    return Profile.fromMap(map);
  }

  Future<String> ensureProfileClientId(int profileId) async {
    final db = await database;
    final rows = await db.query(
      'profiles',
      columns: ['client_id'],
      where: 'id = ?',
      whereArgs: [profileId],
      limit: 1,
    );
    if (rows.isEmpty) {
      throw StateError('Profile $profileId does not exist');
    }
    final existing = rows.first['client_id'] as String?;
    if (existing != null && existing.isNotEmpty) return existing;

    final clientId = _uuid.v4();
    await db.update(
      'profiles',
      {'client_id': clientId},
      where: 'id = ?',
      whereArgs: [profileId],
    );
    return clientId;
  }

  Future<int> resolveProfileId({
    required String? clientId,
    required String? name,
  }) async {
    final db = await database;
    if (clientId != null && clientId.isNotEmpty) {
      final rows = await db.query(
        'profiles',
        columns: ['id'],
        where: 'client_id = ?',
        whereArgs: [clientId],
        limit: 1,
      );
      if (rows.isNotEmpty) return rows.first['id']! as int;
    }

    final profiles = await getProfiles();
    if (clientId == null || clientId.isEmpty) {
      if (profiles.isNotEmpty) return profiles.first.id!;
      return insertProfile(Profile(name: 'User'));
    }

    return insertProfile(
      Profile(
        clientId: clientId,
        name: name?.trim().isNotEmpty == true ? name!.trim() : 'User',
      ),
    );
  }

  Future<int> updateProfile(Profile profile) async {
    final db = await database;
    final map = profile.toMap()..remove('id');
    if (profile.clientId == null || profile.clientId!.isEmpty) {
      // A model loaded before sync may not know the ID that sync assigned in
      // SQLite. Never erase or rotate that durable identity during an edit.
      map.remove('client_id');
    }
    map['characteristics'] = jsonEncode(map['characteristics']);
    map['preferences'] = jsonEncode(map['preferences']);
    return await db.update(
      'profiles',
      map,
      where: 'id = ?',
      whereArgs: [profile.id],
    );
  }

  Future<int> deleteProfile(int id) async {
    final db = await database;
    return await db.delete('profiles', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> deleteDatabase() async {
    final path = join(await getDatabasesPath(), _databaseName);
    await databaseFactory.deleteDatabase(path);
    _database = null;
  }

  // Chat Messages CRUD operations
  Future<int> insertChatMessage(
    ChatMessage message, {
    bool enqueueSync = true,
  }) async {
    final db = await database;
    final clientId = message.clientId ?? _uuid.v4();
    final persistedMessage = message.copyWith(clientId: clientId);

    final insertedId = await db.transaction((transaction) async {
      final existing = await transaction.query(
        'chat_messages',
        columns: ['id'],
        where: 'client_id = ?',
        whereArgs: [clientId],
        limit: 1,
      );
      if (existing.isNotEmpty) {
        return existing.first['id']! as int;
      }

      final id = await transaction.insert(
        'chat_messages',
        persistedMessage.toMap(),
      );
      if (enqueueSync) {
        await _enqueueSyncOperation(
          transaction,
          entityType: 'message',
          operation: 'create',
          localId: id,
        );
      }
      return id;
    });

    if (enqueueSync) {
      syncService.schedulePendingOperations();
    }
    return insertedId;
  }

  Future<void> _enqueueSyncOperation(
    DatabaseExecutor executor, {
    required String entityType,
    required String operation,
    required int localId,
  }) async {
    await executor.insert('sync_outbox', {
      'entity_type': entityType,
      'operation': operation,
      'local_id': localId,
      'created_at': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  Future<List<Map<String, dynamic>>> getPendingSyncOperations({
    int limit = 100,
  }) async {
    final db = await database;
    final now = DateTime.now().toUtc().toIso8601String();
    return db.query(
      'sync_outbox',
      where: 'next_attempt_at IS NULL OR next_attempt_at <= ?',
      whereArgs: [now],
      orderBy: 'created_at ASC, id ASC',
      limit: limit,
    );
  }

  Future<int> getPendingSyncOperationCount() async {
    final db = await database;
    return Sqflite.firstIntValue(
          await db.rawQuery('SELECT COUNT(*) FROM sync_outbox'),
        ) ??
        0;
  }

  Future<int> getQuarantinedSyncOperationCount() async {
    final db = await database;
    return Sqflite.firstIntValue(
          await db.rawQuery('SELECT COUNT(*) FROM sync_outbox_quarantine'),
        ) ??
        0;
  }

  Future<void> quarantineSyncOperation(
    int outboxId, {
    required String reason,
    Object? error,
  }) async {
    final db = await database;
    await db.transaction((transaction) async {
      final rows = await transaction.query(
        'sync_outbox',
        where: 'id = ?',
        whereArgs: [outboxId],
        limit: 1,
      );
      if (rows.isEmpty) return;
      final row = rows.first;
      await transaction.insert('sync_outbox_quarantine', {
        'source_outbox_id': outboxId,
        'entity_type': row['entity_type'],
        'operation': row['operation'],
        'local_id': row['local_id'],
        'attempts': row['attempts'],
        'created_at': row['created_at'],
        'last_error': error?.toString() ?? row['last_error'],
        'quarantined_at': DateTime.now().toUtc().toIso8601String(),
        'reason': reason,
      }, conflictAlgorithm: ConflictAlgorithm.ignore);
      await transaction.delete(
        'sync_outbox',
        where: 'id = ?',
        whereArgs: [outboxId],
      );
      await _pruneSyncOutboxQuarantine(transaction);
    });
  }

  Future<void> _quarantineMatchingSyncOperations(
    DatabaseExecutor executor, {
    required String where,
    required List<Object?> whereArgs,
    required String reason,
  }) async {
    final now = DateTime.now().toUtc().toIso8601String();
    await executor.rawInsert(
      '''
      INSERT OR IGNORE INTO sync_outbox_quarantine(
        source_outbox_id,
        entity_type,
        operation,
        local_id,
        attempts,
        created_at,
        last_error,
        quarantined_at,
        reason
      )
      SELECT id, entity_type, operation, local_id, attempts, created_at,
             last_error, ?, ?
      FROM sync_outbox
      WHERE $where
    ''',
      [now, reason, ...whereArgs],
    );
    await executor.delete('sync_outbox', where: where, whereArgs: whereArgs);
  }

  Future<void> _pruneSyncOutboxQuarantine(DatabaseExecutor executor) async {
    final cutoff = DateTime.now()
        .toUtc()
        .subtract(const Duration(days: 30))
        .toIso8601String();
    await executor.delete(
      'sync_outbox_quarantine',
      where: 'quarantined_at < ?',
      whereArgs: [cutoff],
    );
    await executor.rawDelete('''
      DELETE FROM sync_outbox_quarantine
      WHERE id NOT IN (
        SELECT id
        FROM sync_outbox_quarantine
        ORDER BY id DESC
        LIMIT 500
      )
    ''');
  }

  Future<void> completeSyncOperation(int outboxId) async {
    final db = await database;
    await db.delete('sync_outbox', where: 'id = ?', whereArgs: [outboxId]);
  }

  Future<void> failSyncOperation(
    int outboxId, {
    required int attempts,
    required Object error,
  }) async {
    final db = await database;
    final nextAttempts = attempts + 1;
    final boundedAttempts = nextAttempts > 8 ? 8 : nextAttempts;
    final calculatedBackoff = 1 << boundedAttempts;
    final backoffSeconds = calculatedBackoff > 300 ? 300 : calculatedBackoff;
    final errorMessage = error.toString();
    await db.update(
      'sync_outbox',
      {
        'attempts': nextAttempts,
        'next_attempt_at': DateTime.now()
            .toUtc()
            .add(Duration(seconds: backoffSeconds))
            .toIso8601String(),
        'last_error': errorMessage.length <= 500
            ? errorMessage
            : errorMessage.substring(0, 500),
      },
      where: 'id = ?',
      whereArgs: [outboxId],
    );
  }

  Future<ChatMessage?> getChatMessage(int id) async {
    final db = await database;
    final rows = await db.query(
      'chat_messages',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : ChatMessage.fromMap(rows.first);
  }

  Future<ChatMessage?> getChatMessageByClientId(String clientId) async {
    final db = await database;
    final rows = await db.query(
      'chat_messages',
      where: 'client_id = ?',
      whereArgs: [clientId],
      limit: 1,
    );
    return rows.isEmpty ? null : ChatMessage.fromMap(rows.first);
  }

  Future<String> ensureMessageClientId(int messageId) async {
    final db = await database;
    final rows = await db.query(
      'chat_messages',
      columns: ['client_id'],
      where: 'id = ?',
      whereArgs: [messageId],
      limit: 1,
    );
    if (rows.isEmpty) {
      throw StateError('Message $messageId does not exist');
    }
    final existing = rows.first['client_id'] as String?;
    if (existing != null && existing.isNotEmpty) return existing;

    final clientId = _uuid.v4();
    await db.update(
      'chat_messages',
      {'client_id': clientId},
      where: 'id = ?',
      whereArgs: [messageId],
    );
    return clientId;
  }

  Future<bool> adoptMessageClientId(int messageId, String clientId) async {
    final db = await database;
    return db.transaction((txn) async {
      final conflict = await txn.query(
        'chat_messages',
        columns: ['id'],
        where: 'client_id = ? AND id <> ?',
        whereArgs: [clientId, messageId],
        limit: 1,
      );
      if (conflict.isNotEmpty) return false;
      return await txn.update(
            'chat_messages',
            {'client_id': clientId},
            where: 'id = ?',
            whereArgs: [messageId],
          ) >
          0;
    });
  }

  // Batch insert multiple chat messages efficiently using transactions
  Future<List<int>> batchInsertChatMessages(List<ChatMessage> messages) async {
    if (messages.isEmpty) return [];

    final db = await database;
    final stopwatch = Stopwatch()..start();
    final List<int> insertedIds = [];

    await db.transaction((txn) async {
      for (final message in messages) {
        final clientId = message.clientId ?? _uuid.v4();
        final existing = await txn.query(
          'chat_messages',
          columns: ['id'],
          where: 'client_id = ?',
          whereArgs: [clientId],
          limit: 1,
        );
        if (existing.isNotEmpty) {
          insertedIds.add(existing.first['id']! as int);
        } else {
          final id = await txn.insert(
            'chat_messages',
            message.copyWith(clientId: clientId).toMap(),
          );
          insertedIds.add(id);
          await _enqueueSyncOperation(
            txn,
            entityType: 'message',
            operation: 'create',
            localId: id,
          );
        }
      }
    });

    final elapsed = stopwatch.elapsedMilliseconds;
    debugPrint(
      '[DatabaseService] Batch inserted ${messages.length} messages in ${elapsed}ms',
    );
    syncService.schedulePendingOperations();
    return insertedIds;
  }

  // Batch update multiple messages efficiently
  Future<void> batchUpdateChatMessages(List<ChatMessage> messages) async {
    if (messages.isEmpty) return;

    final db = await database;
    final stopwatch = Stopwatch()..start();

    await db.transaction((txn) async {
      for (final message in messages) {
        if (message.id != null) {
          final values = message.toMap()..remove('id');
          if (message.clientId == null || message.clientId!.isEmpty) {
            values.remove('client_id');
          }
          await txn.update(
            'chat_messages',
            values,
            where: 'id = ?',
            whereArgs: [message.id],
          );
        }
      }
    });

    final elapsed = stopwatch.elapsedMilliseconds;
    print(
      '[DatabaseService] Batch updated ${messages.length} messages in ${elapsed}ms',
    );
  }

  Future<int> updateChatMessage(ChatMessage message) async {
    final db = await database;
    final values = message.toMap()..remove('id');
    if (message.clientId == null || message.clientId!.isEmpty) {
      values.remove('client_id');
    }
    return await db.update(
      'chat_messages',
      values,
      where: 'id = ?',
      whereArgs: [message.id],
    );
  }

  Future<List<ChatMessage>> getChatMessages({
    int? profileId,
    int? conversationId,
    int limit = 100,
    int offset = 0,
  }) async {
    final db = await database;
    final whereClauses = <String>[];
    final whereArgs = <dynamic>[];

    if (profileId != null) {
      whereClauses.add('profile_id = ?');
      whereArgs.add(profileId);
    }

    if (conversationId != null) {
      whereClauses.add('conversation_id = ?');
      whereArgs.add(conversationId);
    }

    final maps = await db.query(
      'chat_messages',
      where: whereClauses.isEmpty ? null : whereClauses.join(' AND '),
      whereArgs: whereArgs.isEmpty ? null : whereArgs,
      orderBy: 'timestamp DESC',
      limit: limit,
      offset: offset,
    );

    final messages = List.generate(
      maps.length,
      (i) => ChatMessage.fromMap(maps[i]),
    );
    return messages.reversed.toList(); // Return in chronological order
  }

  Future<int> deleteAllChatMessages({int? profileId}) async {
    final db = await database;
    if (profileId != null) {
      return await db.delete(
        'chat_messages',
        where: 'profile_id = ?',
        whereArgs: [profileId],
      );
    } else {
      return await db.delete('chat_messages');
    }
  }

  /// Deletes exactly one message row by its primary key.
  ///
  /// Replaces `deleteChatMessagesBefore`, which filtered only on
  /// `timestamp < ?` plus `profile_id` and therefore deleted every message
  /// a user had ever sent before the target — across all conversations —
  /// when the UI asked to delete a single message. Any call site that ever
  /// needs a bulk delete must name its blast radius explicitly in its own
  /// method name; this one cannot.
  Future<int> deleteChatMessageById(int id) async {
    final db = await database;
    return await db.delete(
      'chat_messages',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Records message-delete intent before the row disappears (see
  /// `_createMessageDeletionTombstonesTable`). Upserts, so a retry can
  /// fill in a server id that was unknown at first attempt.
  Future<void> recordMessageDeletion({
    required String clientId,
    String? serverId,
  }) async {
    final db = await database;
    await db.insert(
      'message_deletion_tombstones',
      <String, Object?>{
        'client_id': clientId,
        'server_id': serverId,
        'deleted_at': DateTime.now().toUtc().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Oldest-first pending deletions for the sync worker's replay pass.
  Future<List<Map<String, Object?>>> getPendingMessageDeletions({
    int limit = 50,
  }) async {
    final db = await database;
    return await db.query(
      'message_deletion_tombstones',
      orderBy: 'deleted_at',
      limit: limit,
    );
  }

  /// Identities pending delete propagation. The pull/merge path skips any
  /// remote message matching either set, which is what makes a local delete
  /// durable while the server copy awaits confirmation. Server (uuid) ids
  /// are checked for remote rows predating client_id backfill.
  Future<({Set<String> clientIds, Set<String> serverIds})>
      getTombstonedMessageIds() async {
    final db = await database;
    final rows = await db.query(
      'message_deletion_tombstones',
      columns: const ['client_id', 'server_id'],
    );
    return (
      clientIds: {
        for (final row in rows) row['client_id']! as String,
      },
      serverIds: {
        for (final row in rows)
          if (row['server_id'] != null) row['server_id']! as String,
      },
    );
  }

  Future<void> clearMessageDeletion(String clientId) async {
    final db = await database;
    await db.delete(
      'message_deletion_tombstones',
      where: 'client_id = ?',
      whereArgs: [clientId],
    );
  }

  /// Drops queued upserts for a message being deleted, so the outbox does
  /// not later upload (or quarantine) a row the user already deleted.
  Future<void> removeMessageSyncOperations(int localMessageId) async {
    final db = await database;
    await db.delete(
      'sync_outbox',
      where: "entity_type = 'message' AND local_id = ?",
      whereArgs: [localMessageId],
    );
  }

  Future<int> clearChatMessagesAudioFiles() async {
    final db = await database;
    // We're not actually deleting the files here, just the references
    // The actual file deletion should be handled separately
    return await db.update('chat_messages', {
      'audio_path': null,
    }, where: 'audio_path IS NOT NULL');
  }

  // Check integrity first and only replace a database when SQLite explicitly
  // reports corruption. Operational/migration errors are surfaced so the
  // original file is preserved for recovery.
  Future<bool> checkAndRepairDatabase() async {
    final db = await database;
    final integrityRows = await db.rawQuery('PRAGMA quick_check');
    final integrityMessages = integrityRows
        .expand((row) => row.values)
        .map((value) => value.toString())
        .toList();
    final isHealthy = isIntegrityResultHealthy(integrityMessages);

    if (!isHealthy) {
      await _replaceCorruptDatabaseWithBackup(integrityMessages);
      return true;
    }

    await _repairSchemaIfNeeded(db);
    return false;
  }

  @visibleForTesting
  static bool isIntegrityResultHealthy(Iterable<Object?> values) {
    final messages = values.map((value) => value.toString()).toList();
    return messages.length == 1 && messages.single.toLowerCase() == 'ok';
  }

  Future<void> _replaceCorruptDatabaseWithBackup(
    List<String> integrityMessages,
  ) async {
    final databasesPath = await getDatabasesPath();
    final currentPath = join(databasesPath, _databaseName);
    final currentFile = File(currentPath);
    final backupPath =
        '$currentPath.corrupt-${DateTime.now().toUtc().millisecondsSinceEpoch}.bak';

    if (_database != null) {
      await _database!.close();
      _database = null;
    }
    if (await currentFile.exists()) {
      await currentFile.copy(backupPath);
    }

    await databaseFactory.deleteDatabase(currentPath);
    _database = await _initDatabase();
    debugPrint(
      '[DatabaseService] SQLite reported corruption '
      '(${integrityMessages.join('; ')}). Original preserved at $backupPath',
    );
  }

  Future<void> _repairSchemaIfNeeded(Database db) async {
    // Ensure core tables exist.
    await db.execute('''
      CREATE TABLE IF NOT EXISTS profiles(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        client_id TEXT,
        name TEXT NOT NULL,
        createdAt TEXT,
        characteristics TEXT,
        preferences TEXT,
        avatarPath TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS conversations(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        client_id TEXT,
        title TEXT,
        is_pinned INTEGER DEFAULT 0,
        created_at TEXT,
        updated_at TEXT,
        archived_at TEXT,
        deleted_at TEXT,
        profile_id INTEGER
      )
    ''');

    await _createChatMessagesTable(db);
    await _createAIPersonalitiesTable(db);
    await _createContentReportsTable(db);
    await _createKnowledgeItemsTable(db);
    await _createKnowledgeSourcesTables(db);
    await _createSyncOutboxTable(db);
    await _createSyncOutboxQuarantineTable(db);

    // Ensure additive columns exist.
    await _safeAddColumn(
      db,
      table: 'knowledge_items',
      column: 'cloud_id',
      definition: 'TEXT',
    );
    await _safeAddColumn(
      db,
      table: 'knowledge_items',
      column: 'source_type',
      definition: "TEXT NOT NULL DEFAULT 'manual'",
    );
    await db.execute('''
      CREATE UNIQUE INDEX IF NOT EXISTS idx_knowledge_items_cloud_id
      ON knowledge_items(cloud_id)
      WHERE cloud_id IS NOT NULL
    ''');

    await _safeAddColumn(
      db,
      table: 'profiles',
      column: 'client_id',
      definition: 'TEXT',
    );
    await _safeAddColumn(
      db,
      table: 'conversations',
      column: 'client_id',
      definition: 'TEXT',
    );
    await _safeAddColumn(
      db,
      table: 'chat_messages',
      column: 'client_id',
      definition: 'TEXT',
    );
    await _safeAddColumn(
      db,
      table: 'profiles',
      column: 'avatarPath',
      definition: 'TEXT',
    );
    await _safeAddColumn(
      db,
      table: 'profiles',
      column: 'createdAt',
      definition: 'TEXT',
    );
    await _ensureSyncIdentityIndexes(db);
    await _safeAddColumn(
      db,
      table: 'chat_messages',
      column: 'image_paths',
      definition: 'TEXT',
    );
    await _safeAddColumn(
      db,
      table: 'chat_messages',
      column: 'image_urls',
      definition: 'TEXT',
    );
    await _safeAddColumn(
      db,
      table: 'chat_messages',
      column: 'file_paths',
      definition: 'TEXT',
    );
    await _safeAddColumn(
      db,
      table: 'chat_messages',
      column: 'is_welcome_message',
      definition: 'INTEGER DEFAULT 0',
    );
    await _safeAddColumn(
      db,
      table: 'conversations',
      column: 'archived_at',
      definition: 'TEXT',
    );
    await _safeAddColumn(
      db,
      table: 'conversations',
      column: 'deleted_at',
      definition: 'TEXT',
    );
    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_conversations_deleted_at
      ON conversations(deleted_at)
    ''');
    await _safeAddColumn(
      db,
      table: 'chat_messages',
      column: 'conversation_id',
      definition: 'INTEGER',
    );
    await _safeAddColumn(
      db,
      table: 'chat_messages',
      column: 'location_results',
      definition: 'TEXT',
    );
    await _safeAddColumn(
      db,
      table: 'chat_messages',
      column: 'message_type',
      definition: 'INTEGER DEFAULT 0',
    );
    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_chat_messages_profile_conversation_timestamp
      ON chat_messages(profile_id, conversation_id, timestamp DESC)
    ''');
    await _safeAddColumn(
      db,
      table: 'ai_personalities',
      column: 'avatar_path',
      definition: 'TEXT',
    );

    // Ensure there is at least one profile row.
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM profiles'),
    );
    if (count == 0) {
      await _preloadDefaultProfiles(db);
    }
  }

  // Method to completely reset the database
  Future<void> resetDatabase() async {
    try {
      // Close the current database connection
      if (_database != null) {
        await _database!.close();
        _database = null;
      }

      // Delete the database file
      final path = join(await getDatabasesPath(), _databaseName);
      await databaseFactory.deleteDatabase(path);

      // print('Database deleted, will be recreated on next access');

      // Reinitialize database (this will trigger onCreate)
      _database = await _initDatabase();
    } catch (e) {
      // print('Error resetting database: $e');
    }
  }

  // Add methods to update specific aspects of the profile
  Future<void> updateProfileCharacteristics(
    int profileId,
    Map<String, dynamic> characteristics,
  ) async {
    final profile = await getProfile(profileId);
    if (profile != null) {
      final updatedCharacteristics = Map<String, dynamic>.from(
        profile.characteristics,
      );
      updatedCharacteristics.addAll(characteristics);

      final updatedProfile = profile.copyWith(
        characteristics: updatedCharacteristics,
      );

      await updateProfile(updatedProfile);
    }
  }

  Future<void> updateProfilePreferences(
    int profileId,
    Map<String, dynamic> preferences,
  ) async {
    final profile = await getProfile(profileId);
    if (profile != null) {
      final updatedPreferences = Map<String, dynamic>.from(profile.preferences);
      updatedPreferences.addAll(preferences);

      final updatedProfile = profile.copyWith(preferences: updatedPreferences);

      await updateProfile(updatedProfile);
    }
  }

  // Conversation CRUD
  Future<int> insertConversation(
    Map<String, dynamic> conversation, {
    bool enqueueSync = true,
  }) async {
    final db = await database;
    final clientId = conversation['client_id'] as String? ?? _uuid.v4();
    final persistedConversation = Map<String, dynamic>.from(conversation)
      ..['client_id'] = clientId;

    final insertedId = await db.transaction((transaction) async {
      final existing = await transaction.query(
        'conversations',
        columns: ['id'],
        where: 'client_id = ?',
        whereArgs: [clientId],
        limit: 1,
      );
      if (existing.isNotEmpty) {
        return existing.first['id']! as int;
      }

      final id = await transaction.insert(
        'conversations',
        persistedConversation,
      );
      if (enqueueSync) {
        await _enqueueSyncOperation(
          transaction,
          entityType: 'conversation',
          operation: 'create',
          localId: id,
        );
      }
      return id;
    });

    if (enqueueSync) {
      syncService.schedulePendingOperations();
    }
    return insertedId;
  }

  Future<int> updateConversation(
    Map<String, dynamic> conversation, {
    bool enqueueSync = true,
  }) async {
    final db = await database;
    final localId = conversation['id'] as int?;
    if (localId == null) return 0;
    final values = Map<String, dynamic>.from(conversation)..remove('id');
    final clientId = values['client_id'] as String?;
    if (clientId == null || clientId.isEmpty) {
      values.remove('client_id');
    }

    final updated = await db.transaction((transaction) async {
      final count = await transaction.update(
        'conversations',
        values,
        where: 'id = ? AND deleted_at IS NULL',
        whereArgs: [localId],
      );
      if (count > 0 && enqueueSync) {
        await _enqueueSyncOperation(
          transaction,
          entityType: 'conversation',
          operation: 'upsert',
          localId: localId,
        );
      }
      return count;
    });
    if (updated > 0 && enqueueSync) {
      syncService.schedulePendingOperations();
    }
    return updated;
  }

  Future<int> markConversationDeleted(int id) async {
    final deletedAt = DateTime.now().toUtc();
    final updated = await _markConversationDeleted(
      id,
      deletedAt: deletedAt,
      enqueueDeletion: true,
    );
    if (updated > 0) {
      syncService.schedulePendingOperations();
    }
    return updated;
  }

  Future<int> markConversationsDeletedForProfile(int profileId) async {
    final db = await database;
    final deletedAt = DateTime.now().toUtc();
    final count = await db.transaction((txn) async {
      final rows = await txn.query(
        'conversations',
        columns: ['id'],
        where: 'profile_id = ? AND deleted_at IS NULL',
        whereArgs: [profileId],
      );
      var updated = 0;
      for (final row in rows) {
        updated += await _markConversationDeletedInTransaction(
          txn,
          row['id']! as int,
          deletedAt: deletedAt,
          enqueueDeletion: true,
          pruneQuarantine: false,
        );
      }
      await _pruneSyncOutboxQuarantine(txn);
      return updated;
    });
    if (count > 0) {
      syncService.schedulePendingOperations();
    }
    return count;
  }

  Future<int> applyRemoteConversationTombstone(
    int id, {
    required DateTime deletedAt,
  }) => _markConversationDeleted(
    id,
    deletedAt: deletedAt,
    enqueueDeletion: false,
  );

  Future<int> _markConversationDeleted(
    int id, {
    required DateTime deletedAt,
    required bool enqueueDeletion,
  }) async {
    final db = await database;
    return db.transaction(
      (txn) => _markConversationDeletedInTransaction(
        txn,
        id,
        deletedAt: deletedAt,
        enqueueDeletion: enqueueDeletion,
      ),
    );
  }

  Future<int> _markConversationDeletedInTransaction(
    Transaction txn,
    int id, {
    required DateTime deletedAt,
    required bool enqueueDeletion,
    bool pruneQuarantine = true,
  }) async {
    final rows = await txn.query(
      'conversations',
      columns: ['id', 'deleted_at'],
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return 0;

    final timestamp = deletedAt.toUtc().toIso8601String();
    final updated = await txn.update(
      'conversations',
      {
        'deleted_at': rows.first['deleted_at'] ?? timestamp,
        'updated_at': timestamp,
      },
      where: 'id = ?',
      whereArgs: [id],
    );

    await _quarantineMatchingSyncOperations(
      txn,
      where:
          "entity_type = 'conversation' AND local_id = ?${enqueueDeletion ? " AND operation <> 'delete'" : ''}",
      whereArgs: [id],
      reason: enqueueDeletion
          ? 'superseded_by_conversation_delete'
          : 'superseded_by_remote_tombstone',
    );
    await _quarantineMatchingSyncOperations(
      txn,
      where: '''
        entity_type = 'message'
        AND local_id IN (
          SELECT id FROM chat_messages WHERE conversation_id = ?
        )
      ''',
      whereArgs: [id],
      reason: enqueueDeletion
          ? 'parent_conversation_deleted'
          : 'parent_conversation_tombstoned_remotely',
    );

    if (enqueueDeletion) {
      await _enqueueSyncOperation(
        txn,
        entityType: 'conversation',
        operation: 'delete',
        localId: id,
      );
    }
    if (pruneQuarantine) {
      await _pruneSyncOutboxQuarantine(txn);
    }
    return updated;
  }

  Future<int> purgeConversation(int id) async {
    final db = await database;
    return db.transaction((txn) async {
      await _quarantineMatchingSyncOperations(
        txn,
        where: "entity_type = 'conversation' AND local_id = ?",
        whereArgs: [id],
        reason: 'conversation_purged_after_tombstone',
      );
      await _quarantineMatchingSyncOperations(
        txn,
        where: '''
          entity_type = 'message'
          AND local_id IN (
            SELECT id FROM chat_messages WHERE conversation_id = ?
          )
        ''',
        whereArgs: [id],
        reason: 'message_purged_after_conversation_tombstone',
      );
      await txn.update(
        'knowledge_items',
        {'conversation_id': null},
        where: 'conversation_id = ?',
        whereArgs: [id],
      );
      await txn.delete(
        'chat_messages',
        where: 'conversation_id = ?',
        whereArgs: [id],
      );
      return txn.delete('conversations', where: 'id = ?', whereArgs: [id]);
    });
  }

  @Deprecated('Use purgeConversation only after a confirmed tombstone.')
  Future<int> deleteConversation(int id) => purgeConversation(id);

  Future<List<Map<String, dynamic>>> getConversations({
    int? profileId,
    bool pinnedFirst = true,
    bool includeArchived = false,
    bool archivedOnly = false,
  }) async {
    final db = await database;
    final orderBy = pinnedFirst
        ? 'is_pinned DESC, updated_at DESC'
        : 'updated_at DESC';
    final where = <String>[];
    final whereArgs = <Object?>[];

    where.add('deleted_at IS NULL');

    if (profileId != null) {
      where.add('profile_id = ?');
      whereArgs.add(profileId);
    }
    if (archivedOnly) {
      where.add('archived_at IS NOT NULL');
    } else if (!includeArchived) {
      where.add('archived_at IS NULL');
    }

    return db.query(
      'conversations',
      where: where.join(' AND '),
      whereArgs: whereArgs.isEmpty ? null : whereArgs,
      orderBy: orderBy,
    );
  }

  Future<Set<int>> searchConversationMessageIds(
    String query, {
    int? profileId,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return <int>{};

    final db = await database;
    final where = <String>[
      'conversation_id IS NOT NULL',
      'instr(lower(message), lower(?)) > 0',
    ];
    final whereArgs = <Object?>[trimmed];
    if (profileId != null) {
      where.add('profile_id = ?');
      whereArgs.add(profileId);
    }

    final rows = await db.query(
      'chat_messages',
      columns: ['conversation_id'],
      distinct: true,
      where: where.join(' AND '),
      whereArgs: whereArgs,
    );
    return rows.map((row) => row['conversation_id']).whereType<int>().toSet();
  }

  // Get all conversations (for migration)
  Future<List<Map<String, dynamic>>> getAllConversations({
    bool includeDeleted = false,
  }) async {
    final db = await database;
    return await db.query(
      'conversations',
      where: includeDeleted ? null : 'deleted_at IS NULL',
      orderBy: 'created_at ASC',
    );
  }

  /// Build a portable JSON snapshot of all local user data for the "Export
  /// my data" Settings action (plan 4.3, commit 1.3). Covers profiles,
  /// conversations, and chat messages on this device; server-side rows and
  /// attachment binaries are out of scope for this client export (server
  /// deletion is handled by delete-account). Timestamped filename is
  /// returned alongside the encoded payload so the caller can write/share it
  /// without touching the database again.
  Future<({String filename, String json})> exportUserDataJson() async {
    final db = await database;
    final profiles = await db.query('profiles', orderBy: 'id ASC');
    final conversations = await db.query(
      'conversations',
      orderBy: 'created_at ASC',
    );
    final messages = await db.query(
      'chat_messages',
      orderBy: 'timestamp ASC',
    );
    final payload = <String, dynamic>{
      'exported_at': DateTime.now().toUtc().toIso8601String(),
      'app': 'HowAI',
      'local_database_version': 23,
      'profiles': profiles,
      'conversations': conversations,
      'messages': messages,
    };
    final encoded = const JsonEncoder.withIndent('  ').convert(payload);
    final stamp = DateTime.now().toUtc().toIso8601String().split(':').join('-');
    return (filename: 'howai-export-$stamp.json', json: encoded);
  }

  // Get a single conversation by ID
  Future<Map<String, dynamic>?> getConversation(int id) async {
    final db = await database;
    final results = await db.query(
      'conversations',
      where: 'id = ? AND deleted_at IS NULL',
      whereArgs: [id],
      limit: 1,
    );
    return results.isNotEmpty ? results.first : null;
  }

  Future<Map<String, dynamic>?> getConversationIncludingDeleted(int id) async {
    final db = await database;
    final results = await db.query(
      'conversations',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return results.isNotEmpty ? results.first : null;
  }

  Future<Map<String, dynamic>?> getConversationByClientId(
    String clientId,
  ) async {
    final db = await database;
    final results = await db.query(
      'conversations',
      where: 'client_id = ? AND deleted_at IS NULL',
      whereArgs: [clientId],
      limit: 1,
    );
    return results.isNotEmpty ? results.first : null;
  }

  Future<Map<String, dynamic>?> getConversationByClientIdIncludingDeleted(
    String clientId,
  ) async {
    final db = await database;
    final results = await db.query(
      'conversations',
      where: 'client_id = ?',
      whereArgs: [clientId],
      limit: 1,
    );
    return results.isNotEmpty ? results.first : null;
  }

  Future<String> ensureConversationClientId(int conversationId) async {
    final db = await database;
    final rows = await db.query(
      'conversations',
      columns: ['client_id'],
      where: 'id = ?',
      whereArgs: [conversationId],
      limit: 1,
    );
    if (rows.isEmpty) {
      throw StateError('Conversation $conversationId does not exist');
    }
    final existing = rows.first['client_id'] as String?;
    if (existing != null && existing.isNotEmpty) return existing;

    final clientId = _uuid.v4();
    await db.update(
      'conversations',
      {'client_id': clientId},
      where: 'id = ?',
      whereArgs: [conversationId],
    );
    return clientId;
  }

  // Get messages for a specific conversation
  Future<List<Map<String, dynamic>>> getConversationMessages(
    int conversationId,
  ) async {
    final db = await database;
    return await db.query(
      'chat_messages',
      where: 'conversation_id = ?',
      whereArgs: [conversationId],
      orderBy: 'timestamp ASC',
    );
  }

  Future<int> deleteAllConversations({int? profileId}) async {
    final db = await database;
    if (profileId != null) {
      return await db.delete(
        'conversations',
        where: 'profile_id = ?',
        whereArgs: [profileId],
      );
    } else {
      return await db.delete('conversations');
    }
  }

  // AI Personality CRUD operations
  Future<int> insertAIPersonality(dynamic aiPersonality) async {
    final db = await database;
    return await db.insert('ai_personalities', aiPersonality.toMap());
  }

  Future<dynamic> getAIPersonalityForProfile(int profileId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'ai_personalities',
      where: 'profile_id = ? AND is_active = 1',
      whereArgs: [profileId],
      limit: 1,
    );

    if (maps.isEmpty) return null;

    // We need to import the AIPersonality model, but to avoid circular import,
    // we'll return the map and let the provider handle the conversion
    return maps.first;
  }

  Future<int> updateAIPersonality(dynamic aiPersonality) async {
    final db = await database;
    return await db.update(
      'ai_personalities',
      aiPersonality.toMap(),
      where: 'id = ?',
      whereArgs: [aiPersonality.id],
    );
  }

  Future<int> deleteAIPersonality(int id) async {
    final db = await database;
    return await db.delete(
      'ai_personalities',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Map<String, dynamic>>> getAIPersonalitiesForProfile(
    int profileId,
  ) async {
    final db = await database;
    return await db.query(
      'ai_personalities',
      where: 'profile_id = ?',
      whereArgs: [profileId],
      orderBy: 'is_active DESC, updated_at DESC',
    );
  }

  // Knowledge Hub CRUD operations
  Future<int> insertKnowledgeItem(KnowledgeItem item) async {
    final db = await database;
    return await db.insert('knowledge_items', item.toMap());
  }

  Future<List<KnowledgeItem>> getKnowledgeItemsForProfile(
    int profileId, {
    bool activeOnly = false,
    int? limit,
    String? memoryType,
  }) async {
    final db = await database;
    final where = <String>['profile_id = ?'];
    final args = <dynamic>[profileId];

    if (activeOnly) {
      where.add('is_active = 1');
    }

    if (memoryType != null && memoryType.isNotEmpty) {
      where.add('memory_type = ?');
      args.add(memoryType);
    }

    final maps = await db.query(
      'knowledge_items',
      where: where.join(' AND '),
      whereArgs: args,
      orderBy: 'is_pinned DESC, updated_at DESC',
      limit: limit,
    );

    return maps.map(KnowledgeItem.fromMap).toList();
  }

  Future<KnowledgeItem?> getKnowledgeItemById(int id) async {
    final db = await database;
    final maps = await db.query(
      'knowledge_items',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (maps.isEmpty) return null;
    return KnowledgeItem.fromMap(maps.first);
  }

  Future<KnowledgeItem?> getKnowledgeItemByCloudId(String cloudId) async {
    final db = await database;
    final maps = await db.query(
      'knowledge_items',
      where: 'cloud_id = ?',
      whereArgs: [cloudId],
      limit: 1,
    );
    if (maps.isEmpty) return null;
    return KnowledgeItem.fromMap(maps.first);
  }

  Future<int> updateKnowledgeItem(KnowledgeItem item) async {
    final db = await database;
    if (item.id == null) return 0;
    return await db.update(
      'knowledge_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> deleteKnowledgeItem(int id) async {
    final db = await database;
    return await db.delete('knowledge_items', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> clearKnowledgeItemsForProfile(int profileId) async {
    final db = await database;
    return await db.delete(
      'knowledge_items',
      where: 'profile_id = ?',
      whereArgs: [profileId],
    );
  }

  // Knowledge source CRUD operations
  Future<int> insertKnowledgeSource(KnowledgeSource source) async {
    final db = await database;
    return db.insert('knowledge_sources', source.toMap());
  }

  Future<KnowledgeSource?> getKnowledgeSourceById(int id) async {
    final db = await database;
    final maps = await db.query(
      'knowledge_sources',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (maps.isEmpty) return null;
    return KnowledgeSource.fromMap(maps.first);
  }

  Future<List<KnowledgeSource>> getKnowledgeSourcesForProfile(
    int profileId, {
    int? knowledgeItemId,
    KnowledgeExtractionStatus? extractionStatus,
    int? limit,
  }) async {
    final db = await database;
    final where = <String>['profile_id = ?'];
    final args = <dynamic>[profileId];

    if (knowledgeItemId != null) {
      where.add('knowledge_item_id = ?');
      args.add(knowledgeItemId);
    }
    if (extractionStatus != null) {
      where.add('extraction_status = ?');
      args.add(extractionStatus.name);
    }

    final maps = await db.query(
      'knowledge_sources',
      where: where.join(' AND '),
      whereArgs: args,
      orderBy: 'updated_at DESC',
      limit: limit,
    );

    return maps.map(KnowledgeSource.fromMap).toList();
  }

  Future<int> updateKnowledgeSource(KnowledgeSource source) async {
    if (source.id == null) return 0;
    final db = await database;
    return db.update(
      'knowledge_sources',
      source.toMap(),
      where: 'id = ?',
      whereArgs: [source.id],
    );
  }

  Future<int> deleteKnowledgeSource(int id) async {
    final db = await database;
    return db.delete('knowledge_sources', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> replaceKnowledgeSourceChunks(
    int sourceId,
    List<KnowledgeSourceChunk> chunks,
  ) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete(
        'knowledge_source_chunks',
        where: 'source_id = ?',
        whereArgs: [sourceId],
      );

      for (final chunk in chunks) {
        await txn.insert('knowledge_source_chunks', chunk.toMap());
      }
    });
  }

  Future<List<KnowledgeSourceChunk>> getKnowledgeSourceChunks({
    required int profileId,
    int? sourceId,
    int? limit,
  }) async {
    final db = await database;
    final where = <String>['profile_id = ?'];
    final args = <dynamic>[profileId];

    if (sourceId != null) {
      where.add('source_id = ?');
      args.add(sourceId);
    }

    final maps = await db.query(
      'knowledge_source_chunks',
      where: where.join(' AND '),
      whereArgs: args,
      orderBy: sourceId == null ? 'created_at DESC' : 'chunk_index ASC',
      limit: limit,
    );
    return maps.map(KnowledgeSourceChunk.fromMap).toList();
  }

  Future<int> linkKnowledgeItemToSource({
    required int knowledgeItemId,
    required int sourceId,
  }) async {
    final db = await database;
    return db.insert('knowledge_item_sources', {
      'knowledge_item_id': knowledgeItemId,
      'source_id': sourceId,
      'created_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  Future<int> unlinkKnowledgeItemFromSource({
    required int knowledgeItemId,
    required int sourceId,
  }) async {
    final db = await database;
    return db.delete(
      'knowledge_item_sources',
      where: 'knowledge_item_id = ? AND source_id = ?',
      whereArgs: [knowledgeItemId, sourceId],
    );
  }

  Future<List<int>> getSourceIdsForKnowledgeItem(int knowledgeItemId) async {
    final db = await database;
    final rows = await db.query(
      'knowledge_item_sources',
      columns: ['source_id'],
      where: 'knowledge_item_id = ?',
      whereArgs: [knowledgeItemId],
    );
    return rows
        .map((row) => row['source_id'])
        .whereType<int>()
        .toSet()
        .toList();
  }
}
