import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_selectionarea/flutter_markdown_selectionarea.dart';
import 'package:markdown/markdown.dart' as md;

import '../core/theme/howai_theme.dart';
import '../generated/app_localizations.dart';

/// Fenced code blocks in assistant messages (plan C3, commit 3.6):
/// language label, copy button, and horizontal scrolling. Registered as
/// the `pre` builder on the chat MarkdownBody; every other markdown
/// element keeps the package defaults.
///
/// The selectionarea fork (flutter_markdown_selectionarea 0.6.17) routes
/// block-level builders through `visitElementBefore` + `visitText` (it has
/// no block `visitElementAfter` hook and `pre` children are not visited as
/// blocks), so the code text and language class are captured from the
/// already-parsed AST in [visitElementBefore] and the widget is emitted
/// once from [visitText]. The inline `code` builder is deliberately NOT
/// registered, so inline spans keep their default inline styling.
class ChatCodeBlockBuilder extends MarkdownElementBuilder {
  ChatCodeBlock? _pending;

  @override
  void visitElementBefore(md.Element element) {
    if (element.tag != 'pre') return;
    md.Element? codeChild;
    for (final child in element.children ?? const <md.Node>[]) {
      if (child is md.Element && child.tag == 'code') {
        codeChild = child;
        break;
      }
    }
    final language = _languageOf(codeChild?.attributes['class']);
    var code = (codeChild ?? element).textContent;
    // Fenced blocks end with a trailing newline the UI should not show.
    if (code.endsWith('\n')) code = code.substring(0, code.length - 1);
    _pending = ChatCodeBlock(code: code, language: language);
  }

  @override
  Widget? visitText(md.Text text, TextStyle? preferredStyle) {
    // First text node under `pre` emits the block widget; any further text
    // nodes (the parser normally emits exactly one) are swallowed so raw
    // code is never rendered twice.
    final pending = _pending;
    _pending = null;
    return pending;
  }

  static String? _languageOf(String? classes) {
    if (classes == null) return null;
    for (final raw in classes.split(RegExp(r'\s+'))) {
      final cls = raw.trim();
      if (cls.startsWith('language-')) {
        final language = cls.substring('language-'.length);
        if (language.isNotEmpty) return language;
      }
    }
    return null;
  }
}

class ChatCodeBlock extends StatelessWidget {
  const ChatCodeBlock({
    super.key,
    required this.code,
    this.language,
  });

  final String code;
  final String? language;

  @override
  Widget build(BuildContext context) {
    final colors = context.howaiColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final monoStyle = TextStyle(
      fontFamily: 'monospace',
      fontFamilyFallback: const ['Courier', 'Menlo'],
      fontSize: 13,
      height: 1.45,
      color: isDark ? const Color(0xE6FFFFFF) : const Color(0xDD000000),
    );
    return Container(
      // Long unbreakable lines scroll horizontally instead of wrapping or
      // overflowing the bubble.
      constraints: const BoxConstraints(maxWidth: 520),
      margin: const EdgeInsets.symmetric(vertical: 8),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF16181D) : const Color(0xFFF4F5F7),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    (language ?? 'text').toUpperCase(),
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 0.6,
                      fontWeight: FontWeight.w600,
                      color: colors.textTertiary,
                    ),
                  ),
                ),
                SizedBox(
                  height: 32,
                  width: 32,
                  child: IconButton(
                    key: const ValueKey('chat-code-copy'),
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    iconSize: 18,
                    icon: const Icon(Icons.copy_all_outlined),
                    color: colors.textSecondary,
                    tooltip: AppLocalizations.of(context)!.copy,
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: code));
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: const Duration(seconds: 2),
                          content:
                              Text(AppLocalizations.of(context)!.copy),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            // Plain Text: the message body already lives inside a
            // SelectionArea, and nesting SelectableText would create a
            // second selection container.
            child: Text(
              code,
              key: const ValueKey('chat-code-text'),
              style: monoStyle,
            ),
          ),
        ],
      ),
    );
  }
}
