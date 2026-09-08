import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/core/theme/howai_theme.dart';
import 'package:haogpt/generated/app_localizations.dart';
import 'package:haogpt/models/chat_message.dart';
import 'package:haogpt/providers/settings_provider.dart';
import 'package:haogpt/widgets/chat_message_widget.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpMessage(
    WidgetTester tester, {
    required bool isUserMessage,
    bool includeMemoryActions = false,
    List<String>? imagePaths,
    bool selectionMode = false,
    String? text,
    VoidCallback? onRegenerate,
    void Function(ChatMessage)? onEdit,
    void Function(ChatMessage)? onShare,
  }) async {
    final message = ChatMessage(
      message: text ??
          (isUserMessage ? 'Hello HowAI' : 'Hello! How can I help?'),
      isUserMessage: isUserMessage,
      timestamp: DateTime(2026, 7, 15).toIso8601String(),
      imagePaths: imagePaths,
    );

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => SettingsProvider(),
        child: MaterialApp(
          theme: HowAITheme.light(),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ChatMessageWidget(
              message: message,
              messageKey: 1,
              selectionMode: selectionMode,
              selectedMessages: const <int>{},
              onToggleSelection: (_) {},
              onTranslate: (_) {},
              translationPreferenceVersion: 0,
              onDelete: (_) {},
              translatedMessages: const <int, String>{},
              isPlayingAudio: false,
              onPlayAudio: (_) {},
              onSpeakWithHighlight: (_) {},
              onQuickSaveToKnowledgeHub: includeMemoryActions ? (_) {} : null,
              onSaveToKnowledgeHub: includeMemoryActions ? (_) {} : null,
              onRegenerate: onRegenerate,
              onEdit: onEdit,
              onShare: onShare,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('assistant actions stay visible without decorative avatars',
      (tester) async {
    await pumpMessage(tester, isUserMessage: false);

    expect(find.byIcon(Icons.copy), findsOneWidget);
    expect(find.byIcon(Icons.play_circle_outline), findsOneWidget);
    expect(find.byIcon(Icons.flag_outlined), findsOneWidget);
    expect(find.byIcon(Icons.more_horiz), findsOneWidget);
    expect(find.byType(SelectionArea), findsOneWidget);
    expect(find.byType(CircleAvatar), findsNothing);
  });

  testWidgets('user message keeps the subtle bubble without an avatar',
      (tester) async {
    await pumpMessage(tester, isUserMessage: true);

    expect(find.text('Hello HowAI'), findsOneWidget);
    expect(find.byType(CircleAvatar), findsNothing);
    expect(find.byIcon(Icons.flag_outlined), findsNothing);
  });

  testWidgets('user message actions use a compact anchored menu',
      (tester) async {
    await pumpMessage(
      tester,
      isUserMessage: true,
      includeMemoryActions: true,
    );

    await tester.longPress(find.text('Hello HowAI'));
    await tester.pumpAndSettle();

    final menu = find.byKey(const ValueKey('user-message-actions'));
    expect(menu, findsOneWidget);
    expect(tester.getSize(menu).width, lessThanOrEqualTo(342));
    expect(tester.getSize(menu).height, lessThanOrEqualTo(74));
    expect(find.byIcon(Icons.copy_outlined), findsOneWidget);
    expect(find.byIcon(Icons.translate_outlined), findsOneWidget);
    expect(find.byIcon(Icons.bookmark_add_outlined), findsOneWidget);
    expect(find.byIcon(Icons.edit_note_outlined), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
  });

  testWidgets('generated image preview uses 80 percent of the phone width',
      (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await pumpMessage(
      tester,
      isUserMessage: false,
      imagePaths: const [
        'data:image/png;base64,'
            'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk'
            'YAAAAAYAAjCB0C8AAAAASUVORK5CYII=',
      ],
    );

    expect(find.byType(Image), findsOneWidget);
    final preview = tester.widget<Image>(find.byType(Image));
    expect(preview.width, 320);
    expect(preview.height, isNull);
    expect(preview.fit, BoxFit.contain);
  });

  testWidgets('message selection keeps an accessible touch target',
      (tester) async {
    await pumpMessage(
      tester,
      isUserMessage: true,
      selectionMode: true,
    );

    final target = find.byKey(
      const ValueKey<String>('message-selection-target'),
    );
    expect(tester.getSize(target), const Size.square(44));
  });

  testWidgets('share action appears only when the callback is provided',
      (tester) async {
    await pumpMessage(tester, isUserMessage: false);
    expect(find.byIcon(Icons.ios_share), findsNothing);

    ChatMessage? shared;
    await pumpMessage(
      tester,
      isUserMessage: false,
      onShare: (message) => shared = message,
    );
    expect(find.byIcon(Icons.ios_share), findsOneWidget);

    await tester.tap(find.byIcon(Icons.ios_share));
    await tester.pump();
    expect(shared, isNotNull);
    expect(shared!.message, 'Hello! How can I help?');
  });

  testWidgets('regenerate appears only when the callback is provided',
      (tester) async {
    // Without onRegenerate the refresh action is absent (default rows).
    await pumpMessage(tester, isUserMessage: false);
    expect(find.byIcon(Icons.refresh), findsNothing);

    var regenerations = 0;
    await pumpMessage(
      tester,
      isUserMessage: false,
      onRegenerate: () => regenerations++,
    );
    expect(find.byIcon(Icons.refresh), findsOneWidget);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump();
    expect(regenerations, 1);
  });

  testWidgets('edit action appears in the user menu only when enabled',
      (tester) async {
    await pumpMessage(tester, isUserMessage: true);
    await tester.longPress(find.text('Hello HowAI'));
    await tester.pumpAndSettle();
    // Baseline menu has copy/translate/memory/delete, not edit.
    expect(find.byIcon(Icons.edit_outlined), findsNothing);
    // Close the anchored menu before re-pumping (barrier is dismissible).
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    ChatMessage? edited;
    await pumpMessage(
      tester,
      isUserMessage: true,
      onEdit: (message) => edited = message,
    );
    await tester.longPress(find.text('Hello HowAI'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    expect(edited, isNotNull);
    expect(edited!.message, 'Hello HowAI');
  });

  testWidgets('fenced code block gets label, copy button, and raw code',
      (tester) async {
    await pumpMessage(
      tester,
      isUserMessage: false,
      text: 'Try this:\n\n```python\nprint("hi")\n```\n',
    );

    expect(find.byKey(const ValueKey('chat-code-copy')), findsOneWidget);
    expect(find.text('PYTHON'), findsOneWidget);
    // The code body renders verbatim, and the fence itself is gone.
    expect(find.textContaining('print("hi")'), findsOneWidget);
    expect(find.textContaining('```'), findsNothing);
  });

  testWidgets('code block copy writes exactly the code to the clipboard',
      (tester) async {
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        calls.add(call);
        return null;
      },
    );

    await pumpMessage(
      tester,
      isUserMessage: false,
      text: '```dart\nfinal x = 1;\n```\n',
    );
    await tester.tap(find.byKey(const ValueKey('chat-code-copy')));
    await tester.pumpAndSettle();

    final copyCalls = calls.where((c) => c.method == 'Clipboard.setData');
    expect(copyCalls, hasLength(1));
    expect(
      (copyCalls.first.arguments as Map)['text'],
      'final x = 1;',
    );
  });

  testWidgets('unfenced block falls back to a TEXT label', (tester) async {
    await pumpMessage(
      tester,
      isUserMessage: false,
      text: '```\nplain code\n```\n',
    );
    expect(find.text('TEXT'), findsOneWidget);
  });

  testWidgets('inline code spans keep inline styling', (tester) async {
    await pumpMessage(
      tester,
      isUserMessage: false,
      text: 'Run `npm test` first',
    );
    // Inline code must not become a code-block card.
    expect(find.text('INLINE'), findsNothing);
    expect(find.byKey(const ValueKey('chat-code-copy')), findsNothing);
  });
}
