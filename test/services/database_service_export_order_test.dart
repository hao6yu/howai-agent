import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/services/database_service.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Regression test for the conversation-export order (plan C4b).
///
/// Bug: the drawer's `_exportConversation` called `.reversed` on the result
/// of `getChatMessages`, assuming the service returns newest-first. The
/// service already reverses its DESC query before returning (chronological,
/// oldest-first), so the shared Markdown ran newest-to-oldest.
///
/// This pins the exact call shape the drawer's export uses: a single fetch
/// with a lifted limit must come back oldest-first, ready for the
/// chronological `buildConversationMarkdown` renderer.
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

    for (var i = 0; i < 5; i++) {
      await db.insert('chat_messages', {
        'message': 'turn $i',
        'is_user_message': i % 2,
        'timestamp': DateTime.utc(2026, 7, 15, 10, i).toIso8601String(),
        'profile_id': 1,
        'conversation_id': 10,
      });
    }
  });

  tearDown(() async {
    DatabaseService.setDatabaseForTesting(null);
    await db.close();
  });

  test('export-shaped fetch returns chronological order oldest-first',
      () async {
    final messages = await DatabaseService().getChatMessages(
      conversationId: 10,
      limit: 5000, // The drawer export's lifted window.
    );

    expect(messages.map((m) => m.message).toList(), [
      'turn 0',
      'turn 1',
      'turn 2',
      'turn 3',
      'turn 4',
    ]);
    // Guard the premise directly: feeding the result through a reversal
    // would corrupt the export order (the pre-fix behaviour).
    expect(messages.reversed.first.message, 'turn 4');
  });
}
