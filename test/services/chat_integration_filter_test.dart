import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/services/chat_integration_helper.dart';

/// Pins the narrowed reply sanitizer (plan 2.5, commit 1.5): internal tool
/// narration must still be stripped, while ordinary prose that merely
/// mentions similar words must survive. The pre-1.5 list removed any line
/// containing "workflow" or any casing of "STEP n:" mid-answer, which
/// destroyed legitimate content.
void main() {
  group('strips internal narration', () {
    test('pptx download + saved-path lines are removed', () {
      final reply = [
        'Your presentation is ready.',
        'You can download the deck at slide_decks/final_deck.pptx',
        'The file has been saved to /data/user/0/cache/final_deck.pptx',
        'It covers three sections as requested.',
      ].join('\n');

      final filtered = ChatIntegrationHelper.filterTechnicalContent(reply);

      expect(filtered, contains('Your presentation is ready.'));
      expect(filtered, contains('It covers three sections as requested.'));
      expect(filtered, isNot(contains('download')));
      expect(filtered, isNot(contains('/data/')));
    });

    test('tool-name lines are removed', () {
      final reply =
          'Let me call generate_pptx now.\n'
          'Searching via web_search for the latest figures.\n'
          'GDP grew 2.4 percent in the third quarter according to official data.';

      final filtered = ChatIntegrationHelper.filterTechnicalContent(reply);

      expect(filtered, isNot(contains('generate_pptx')));
      expect(filtered, isNot(contains('web_search')));
      expect(filtered, contains('GDP grew 2.4 percent'));
    });

    test('all-caps planning step dumps are removed', () {
      final reply =
          'STEP 1: parse the user file request\n'
          'STEP 2: invoke tool and format result\n'
          'Here is the summary you asked for: sales grew twelve percent year over year.';

      final filtered = ChatIntegrationHelper.filterTechnicalContent(reply);

      expect(filtered, isNot(contains('STEP 1')));
      expect(filtered, isNot(contains('STEP 2')));
      expect(filtered, contains('sales grew twelve percent'));
    });

    test('fully internal reply falls back to a friendly sentence', () {
      final reply = 'The file has been saved and is ready for download';
      expect(
        ChatIntegrationHelper.filterTechnicalContent(reply),
        isNotEmpty,
      );
      expect(
        ChatIntegrationHelper.filterTechnicalContent(reply),
        isNot(contains('download')),
      );
    });
  });

  group('preserves legitimate content', () {
    test('the word workflow survives', () {
      final reply =
          'The Agile workflow splits work into two-week iterations, and the '
          'workflow you describe also benefits from a shared definition of '
          'done so nothing is silently dropped between functions and design.';

      expect(
        ChatIntegrationHelper.filterTechnicalContent(reply),
        contains('workflow'),
      );
    });

    test('"Step 1:" guides and the phrase web search survive', () {
      final reply =
          'Setting up the tool takes one file and three steps:\n'
          'Step 1: install the SDK\n'
          'Step 2: add an API key\n'
          'A quick web search will confirm the current versions.';

      final filtered = ChatIntegrationHelper.filterTechnicalContent(reply);

      expect(filtered, contains('Step 1: install the SDK'));
      expect(filtered, contains('Step 2: add an API key'));
      expect(filtered, contains('web search'));
    });

    test('prose about file paths without leaked paths survives', () {
      final reply =
          'In most file managers you copy a file by selecting it first; the '
          'file path you see in the title bar is just the location of that '
          'document, nothing more is needed here for the tool to work.';

      expect(
        ChatIntegrationHelper.filterTechnicalContent(reply),
        contains('file path'),
      );
    });
  });
}
