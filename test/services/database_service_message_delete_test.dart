import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/services/database_service.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Regression tests for the single-message delete path.
///
/// Bug (2.0.6 and earlier): the chat screen's `_deleteMessage` called
/// `deleteChatMessagesBefore(timestamp + 1ms, profileId: ...)`, which
/// deleted *every* message the profile had before that instant — every
/// earlier message in the current conversation and in all other
/// conversations. Only the tapped row disappeared from the UI until a
/// reload revealed the loss.
///
/// The fix replaces the bulk method with `deleteChatMessageById`, so the
/// whole test suite below is expressed in terms of "exactly one row goes
/// away, everything else survives".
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
          // Mirrors the app schema columns this test needs; foreign keys
          // stay off (sqflite default) so no profile rows are required.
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
          // Mirrors the service's v23 tombstone table (schema kept in
          // DatabaseService._createMessageDeletionTombstonesTable).
          await db.execute('''
            CREATE TABLE IF NOT EXISTS message_deletion_tombstones(
              client_id TEXT PRIMARY KEY,
              server_id TEXT,
              deleted_at TEXT NOT NULL
            )
          ''');
          // Mirrors DatabaseService._createSyncOutboxTable so
          // removeMessageSyncOperations can be exercised.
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
        },
      ),
    );
    DatabaseService.setDatabaseForTesting(db);
  });

  tearDown(() async {
    DatabaseService.setDatabaseForTesting(null);
    await db.close();
  });

  Future<int> insertMessage({
    required String message,
    required String timestamp,
    required int profileId,
    required int conversationId,
  }) {
    return db.insert('chat_messages', {
      'message': message,
      'is_user_message': 1,
      'timestamp': timestamp,
      'profile_id': profileId,
      'conversation_id': conversationId,
    });
  }

  Future<List<int>> remainingIds() async {
    final rows = await db.query('chat_messages', columns: ['id'], orderBy: 'id');
    return rows.map((row) => row['id'] as int).toList();
  }

  /// Recreates the exact 2.0.6 blast radius: a target message with older
  /// neighbours in the same conversation, an older message in a second
  /// conversation of the same profile, and an older message for a second
  /// profile. Returns the target id plus the ids that must survive.
  Future<(int, List<int>)> insertHistoricalBlastRadius() async {
    final olderSameConversation = await insertMessage(
      message: 'older in conversation A',
      timestamp: '2026-01-01T08:00:00.000',
      profileId: 1,
      conversationId: 10,
    );
    final target = await insertMessage(
      message: 'delete me only',
      timestamp: '2026-01-02T08:00:00.000',
      profileId: 1,
      conversationId: 10,
    );
    final newerSameConversation = await insertMessage(
      message: 'newer in conversation A',
      timestamp: '2026-01-03T08:00:00.000',
      profileId: 1,
      conversationId: 10,
    );
    final olderOtherConversation = await insertMessage(
      message: 'older in conversation B',
      timestamp: '2026-01-01T07:00:00.000',
      profileId: 1,
      conversationId: 11,
    );
    final olderOtherProfile = await insertMessage(
      message: 'older in another profile',
      timestamp: '2026-01-01T06:00:00.000',
      profileId: 2,
      conversationId: 20,
    );
    return (
      target,
      [
        olderSameConversation,
        newerSameConversation,
        olderOtherConversation,
        olderOtherProfile,
      ],
    );
  }

  group('deleteChatMessageById', () {
    test('deletes exactly the targeted row from a historical layout', () async {
      final (target, survivors) = await insertHistoricalBlastRadius();

      final deleted = await DatabaseService().deleteChatMessageById(target);

      expect(deleted, 1);
      final remaining = await remainingIds();
      expect(remaining, isNot(contains(target)));
      expect(remaining, unorderedEquals(survivors));
    });

    test('deleting the oldest message of a conversation keeps every later row',
        () async {
      final oldest = await insertMessage(
        message: 'oldest',
        timestamp: '2026-01-01T08:00:00.000',
        profileId: 1,
        conversationId: 10,
      );
      final middle = await insertMessage(
        message: 'middle',
        timestamp: '2026-01-02T08:00:00.000',
        profileId: 1,
        conversationId: 10,
      );
      final newest = await insertMessage(
        message: 'newest',
        timestamp: '2026-01-03T08:00:00.000',
        profileId: 1,
        conversationId: 10,
      );

      await DatabaseService().deleteChatMessageById(oldest);

      expect(await remainingIds(), unorderedEquals([middle, newest]));
    });

    test('reports zero rows deleted for an unknown id', () async {
      expect(await DatabaseService().deleteChatMessageById(9999), 0);
    });

    test('two deletes remove exactly two rows', () async {
      final first = await insertMessage(
        message: 'first',
        timestamp: '2026-01-01T08:00:00.000',
        profileId: 1,
        conversationId: 10,
      );
      final second = await insertMessage(
        message: 'second',
        timestamp: '2026-01-02T08:00:00.000',
        profileId: 1,
        conversationId: 10,
      );
      final third = await insertMessage(
        message: 'third',
        timestamp: '2026-01-03T08:00:00.000',
        profileId: 1,
        conversationId: 10,
      );

      await DatabaseService().deleteChatMessageById(first);
      await DatabaseService().deleteChatMessageById(third);

      expect(await remainingIds(), [second]);
    });
  });

  group('deletion tombstone ledger', () {
    test('records and returns tombstoned ids, upserting on re-record',
        () async {
      await DatabaseService().recordMessageDeletion(
        clientId: 'client-a',
        serverId: null,
      );
      await DatabaseService().recordMessageDeletion(
        clientId: 'client-b',
        serverId: 'uuid-b',
      );
      // Re-record fills in the previously unknown server id without
      // duplicating the row (ConflictAlgorithm.replace).
      await DatabaseService().recordMessageDeletion(
        clientId: 'client-a',
        serverId: 'uuid-a',
      );

      final ids = await DatabaseService().getTombstonedMessageIds();
      expect(ids.clientIds, {'client-a', 'client-b'});
      expect(ids.serverIds, {'uuid-a', 'uuid-b'});

      final rows = await db.query('message_deletion_tombstones');
      expect(rows.length, 2);
    });

    test('pending deletions come back oldest first', () async {
      await DatabaseService().recordMessageDeletion(
        clientId: 'client-newer',
        serverId: 'uuid-newer',
      );
      await DatabaseService().recordMessageDeletion(
        clientId: 'client-older',
        serverId: 'uuid-older',
      );
      // Backdate both deletes so the asserted order does not depend on
      // sub-millisecond wall time between the two inserts above.
      Future<void> backdate(String clientId, String at) => db.update(
            'message_deletion_tombstones',
            {'deleted_at': at},
            where: 'client_id = ?',
            whereArgs: [clientId],
          ).then((_) {});
      await backdate('client-newer', '2026-01-02T00:00:00.000Z');
      await backdate('client-older', '2026-01-01T00:00:00.000Z');

      final pending =
          await DatabaseService().getPendingMessageDeletions(limit: 10);
      expect(
        pending.map((entry) => entry['client_id']),
        ['client-older', 'client-newer'],
      );
    });

    test('clearing removes only the named tombstone', () async {
      await DatabaseService().recordMessageDeletion(
        clientId: 'client-a',
        serverId: 'uuid-a',
      );
      await DatabaseService().recordMessageDeletion(
        clientId: 'client-b',
        serverId: 'uuid-b',
      );

      await DatabaseService().clearMessageDeletion('client-a');

      final ids = await DatabaseService().getTombstonedMessageIds();
      expect(ids.clientIds, {'client-b'});
      expect(ids.serverIds, {'uuid-b'});
    });
  });

  group('removeMessageSyncOperations', () {
    test('drops only queued message operations for the deleted row',
        () async {
      final doomed = await insertMessage(
        message: 'doomed',
        timestamp: '2026-01-01T08:00:00.000',
        profileId: 1,
        conversationId: 10,
      );
      final kept = await insertMessage(
        message: 'kept',
        timestamp: '2026-01-02T08:00:00.000',
        profileId: 1,
        conversationId: 10,
      );
      Future<int> enqueue(int localId, String entity, String op) => db.insert(
            'sync_outbox',
            {
              'entity_type': entity,
              'operation': op,
              'local_id': localId,
              'created_at': '2026-01-01T00:00:00.000Z',
            },
          );

      await enqueue(doomed, 'message', 'upsert');
      await enqueue(kept, 'message', 'upsert');
      await enqueue(doomed, 'conversation', 'upsert');

      await DatabaseService().removeMessageSyncOperations(doomed);

      final rows = await db.query('sync_outbox', orderBy: 'id');
      expect(rows.length, 2);
      expect(
        rows.every((row) =>
            !(row['entity_type'] == 'message' &&
                row['local_id'] == doomed)),
        isTrue,
      );
    });
  });
}
