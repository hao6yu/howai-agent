import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/core/theme/howai_theme.dart';
import 'package:haogpt/generated/app_localizations.dart';
import 'package:haogpt/widgets/chat_inline_error_banner.dart';

void main() {
  Future<void> pumpBanner(
    WidgetTester tester, {
    required VoidCallback onRetry,
    required VoidCallback onDismiss,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: HowAITheme.light(),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Column(
            children: [
              ChatInlineErrorBanner(
                message: 'Something went wrong',
                onRetry: onRetry,
                onDismiss: onDismiss,
              ),
            ],
          ),
        ),
      ),
    );
  }

  testWidgets('banner shows the failure text with retry and dismiss', (
    tester,
  ) async {
    var retries = 0;
    var dismisses = 0;
    await pumpBanner(
      tester,
      onRetry: () => retries++,
      onDismiss: () => dismisses++,
    );

    expect(find.text('Something went wrong'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Retry'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('chat-inline-error-dismiss')),
      findsOneWidget,
    );

    await tester.tap(find.widgetWithText(TextButton, 'Retry'));
    await tester.tap(find.byKey(const ValueKey('chat-inline-error-dismiss')));
    await tester.pump();
    expect(retries, 1);
    expect(dismisses, 1);
  });
}
