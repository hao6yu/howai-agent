import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/models/chat_message.dart';
import 'package:haogpt/widgets/conversation_drawer.dart';

void main() {
  ChatMessage msg(
    String text, {
    bool fromUser = true,
    MessageType type = MessageType.normal,
  }) => ChatMessage(
    message: text,
    isUserMessage: fromUser,
    timestamp: '2026-07-15T10:00:00.000Z',
    messageType: type,
  );

  group('buildConversationMarkdown', () {
    test('renders title and chronological role-labelled entries', () {
      final markdown = buildConversationMarkdown(
        title: 'Trip planning',
        messages: [msg('Where should I go?'), msg('Alps in June.', fromUser: false)],
      );
      expect(markdown, isNotNull);
      expect(markdown, startsWith('# Trip planning'));
      expect(markdown, contains('**User:** Where should I go?'));
      expect(markdown, contains('**HowAI:** Alps in June.'));
      // Chronological: the user question precedes the answer.
      expect(
        markdown!.indexOf('Where should I go?'),
        lessThan(markdown.indexOf('Alps in June.')),
      );
    });

    test('skips non-normal rows and blank text', () {
      final markdown = buildConversationMarkdown(
        title: 'T',
        messages: [
          msg('kept'),
          msg('   '),
          msg('review', type: MessageType.reviewRequest),
          msg('welcome', type: MessageType.welcome),
        ],
      );
      expect(markdown, contains('**User:** kept'));
      expect(markdown, isNot(contains('review')));
      expect(markdown, isNot(contains('welcome')));
    });

    test('returns null when nothing is shareable', () {
      expect(
        buildConversationMarkdown(
          title: 'T',
          messages: [msg('  '), msg('', fromUser: false)],
        ),
        isNull,
      );
      expect(
        buildConversationMarkdown(title: 'T', messages: const []),
        isNull,
      );
    });
  });
}
