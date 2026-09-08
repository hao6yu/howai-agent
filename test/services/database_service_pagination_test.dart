import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/models/chat_message.dart';
import 'package:haogpt/services/database_service.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Regression tests for long-conversation history paging (2.0.7, commit 0.3).
///
/// Bug: `_loadMessagesForConversation` fetched `limit: 100` while `_hasMore`
/// compared the result length against `_pageSize` (50). Any conversation of
/// 100+ messages therefore reported "no more history" on first load and
/// `_loadMoreMessages` never fired — older messages were unreachable.
///
/// The fix makes the initial fetch use `_pageSize`. These tests pin the DB
/// contract the corrected screen relies on: paging with a fixed page size
/// and offset reaches every row exactly once, oldest pages included.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const pageSize = 50; // Mirrors AiChatScreen._pageSize.
  const totalMessages = 120; // More than two pages.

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

    for (var i = 0; i < totalMessages; i++) {
      final timestamp = DateTime.utc(2026)
          .add(Duration(minutes: i))
          .toIso8601String();
      await db.insert('chat_messages', {
        'message': 'message $i',
        'is_user_message': i % 2,
        'timestamp': timestamp,
        'profile_id': 1,
        'conversation_id': 10,
      });
    }
  });

  tearDown(() async {
    DatabaseService.setDatabaseForTesting(null);
    await db.close();
  });

  test('a fixed-size page walk reaches every message exactly once', () async {
    final seen = <String>{};
    var offset = 0;
    var pages = 0;
    List<ChatMessage>? lastPage;

    while (pages < 10) {
      final page = await DatabaseService().getChatMessages(
        profileId: 1,
        conversationId: 10,
        limit: pageSize,
        offset: offset,
      );
      if (page.isEmpty) break;
      // The pre-fix symptom: a full page reported as "not a page full".
      expect(page.length, lessThanOrEqualTo(pageSize));
      seen.addAll(page.map((message) => message.message));
      offset += page.length;
      pages++;
      lastPage = page;
      if (page.length < pageSize) break; // End of history.
    }

    expect(pages, greaterThan(2), reason: 'fixture must span >2 pages');
    expect(seen.length, totalMessages);
    // Oldest page reached: message 0 must appear.
    expect(seen, contains('message 0'));
    // Pages walk newest-to-oldest (getChatMessages returns chronological
    // order per page; the screen inserts older pages at the head).
    expect(lastPage!.first.message, 'message 0');
  });

  test('a conversation of exactly pageSize+1 keeps pagination armed',
      () async {
    // The regression class, smallest case: one page plus one older message.
    // A page-size initial fetch returns a full page, so `_hasMore` (length
    // == pageSize) stays armed and the one older row is one load-more away.
    // The pre-fix 100-limit fetch made 100+ message conversations report
    // length 100 != 50, i.e. "done", hiding the tail forever.
    for (var i = 0; i <= pageSize; i++) {
      final timestamp = DateTime.utc(2026)
          .add(Duration(minutes: i))
          .toIso8601String();
      await db.insert('chat_messages', {
        'message': 'small $i',
        'is_user_message': i % 2,
        'timestamp': timestamp,
        'profile_id': 1,
        'conversation_id': 11,
      });
    }

    final firstPage = await DatabaseService().getChatMessages(
      profileId: 1,
      conversationId: 11,
      limit: pageSize,
      offset: 0,
    );
    expect(firstPage.length, pageSize);
    expect(firstPage.length == pageSize, isTrue,
        reason: 'hasMore heuristic must hold at the first page');

    final secondPage = await DatabaseService().getChatMessages(
      profileId: 1,
      conversationId: 11,
      limit: pageSize,
      offset: firstPage.length,
    );
    expect(secondPage.length, 1);
    expect(secondPage.single.message, 'small 0');
  });
}
