import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/services/database_service.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Tests for the Settings "Export my data" payload (2.1, commit 1.3):
/// profiles, conversations, and chat messages must all be present and
/// complete; the export is raw local state, so anything missing from it is
/// data the user asked for and did not get.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Database db;

  setUp(() async {
    sqfliteFfiInit();
    db = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, _) async {
          await db.execute('''
            CREATE TABLE profiles(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              name TEXT,
              age INTEGER,
              created_at TEXT,
              voice_id TEXT,
              speaking_rate REAL,
              pitch REAL,
              is_default INTEGER DEFAULT 0,
              avatar_uri TEXT
            )
          ''');
          await db.execute('''
            CREATE TABLE conversations(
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
          await db.execute('''
            CREATE TABLE chat_messages(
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
              message_type INTEGER DEFAULT 0
            )
          ''');
        },
      ),
    );
    DatabaseService.setDatabaseForTesting(db);

    await db.insert('profiles', {
      'name': 'Tester',
      'created_at': '2026-01-01T00:00:00.000',
    });
    await db.insert('conversations', {
      'client_id': 'conv-1',
      'title': 'Export me',
      'created_at': '2026-01-02T00:00:00.000',
      'profile_id': 1,
    });
    await db.insert('conversations', {
      'client_id': 'conv-deleted',
      'title': 'Deleted conversation',
      'created_at': '2026-01-03T00:00:00.000',
      'deleted_at': '2026-01-05T00:00:00.000',
      'profile_id': 1,
    });
    await db.insert('chat_messages', {
      'client_id': 'msg-1',
      'message': 'hello',
      'is_user_message': 1,
      'timestamp': '2026-01-02T00:01:00.000',
      'profile_id': 1,
      'conversation_id': 1,
    });
    await db.insert('chat_messages', {
      'client_id': 'msg-2',
      'message': 'reply',
      'is_user_message': 0,
      'timestamp': '2026-01-02T00:02:00.000',
      'profile_id': 1,
      'conversation_id': 1,
    });
  });

  tearDown(() async {
    DatabaseService.setDatabaseForTesting(null);
    await db.close();
  });

  test('export contains profiles, conversations, and messages', () async {
    final export = await DatabaseService().exportUserDataJson();
    final payload = jsonDecode(export.json) as Map<String, dynamic>;

    expect(payload['app'], 'HowAI');
    expect(export.filename, startsWith('howai-export-'));
    expect(export.filename, endsWith('.json'));

    expect(payload['profiles'], hasLength(1));
    expect(
      (payload['profiles'] as List).first['name'],
      'Tester',
    );
    // Deleted conversations are included deliberately: the export is the
    // local database as-is, including tombstone state.
    expect(payload['conversations'], hasLength(2));
    expect(payload['messages'], hasLength(2));

    final messages = payload['messages'] as List;
    // Rows arrive in timestamp order: question then reply.
    expect(messages[0]['message'], 'hello');
    expect(messages[1]['message'], 'reply');
    // JSON-encoded TEXT columns stay verbatim strings (raw-state contract).
    expect(messages[0]['client_id'], 'msg-1');
  });

  test('empty database exports a valid empty payload', () async {
    await db.delete('chat_messages');
    await db.delete('conversations');
    await db.delete('profiles');

    final export = await DatabaseService().exportUserDataJson();
    final payload = jsonDecode(export.json) as Map<String, dynamic>;
    expect(payload['profiles'], isEmpty);
    expect(payload['conversations'], isEmpty);
    expect(payload['messages'], isEmpty);
  });
}
