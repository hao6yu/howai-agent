import 'package:flutter/material.dart';

import '../core/theme/howai_theme.dart';
import '../generated/app_localizations.dart';

/// Inline replacement for the chat error snackbars (plan C1, commit 3.5).
/// Rendered between the message list and the composer so the failure stays
/// attached to the conversation, with a Retry action that replays the
/// captured turn.
class ChatInlineErrorBanner extends StatelessWidget {
  const ChatInlineErrorBanner({
    super.key,
    required this.message,
    required this.onRetry,
    required this.onDismiss,
  });

  final String message;
  final VoidCallback onRetry;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.howaiColors;
    return Padding(
      key: const ValueKey('chat-inline-error'),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: colors.warning.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: colors.warning.withValues(alpha: 0.45)),
        ),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: colors.warning, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: TextStyle(fontSize: 13, color: colors.textPrimary),
              ),
            ),
            TextButton(
              onPressed: onRetry,
              child: Text(l10n.retry),
            ),
            IconButton(
              key: const ValueKey('chat-inline-error-dismiss'),
              visualDensity: VisualDensity.compact,
              iconSize: 18,
              icon: const Icon(Icons.close),
              color: colors.textSecondary,
              tooltip: l10n.cancel,
              onPressed: onDismiss,
            ),
          ],
        ),
      ),
    );
  }
}
