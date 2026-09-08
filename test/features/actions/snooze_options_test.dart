import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/features/actions/presentation/actions_workspace_screen.dart';

/// Commit 2.5 (plan A2): the manual snooze replaced the hardcoded
/// "10 minutes" menu entry with a four-choice picker. This pins the
/// minute math fed into `reminders_snooze` (server enforces the same
/// 1..10080 window).
void main() {
  String label(List<SnoozeOption> options) =>
      options.map((option) => option.label).join('|');

  test('morning offers all four choices with correct minutes', () {
    final options = buildSnoozeOptions(DateTime(2026, 9, 1, 10, 0));
    expect(
      label(options),
      'In 10 minutes|In 1 hour|Tonight|Tomorrow morning',
    );
    expect(options[0].minutes, 10);
    expect(options[1].minutes, 60);
    expect(options[2].minutes, 660, reason: '10:00 -> 21:00');
    expect(options[3].minutes, 1380, reason: '10:00 -> next day 09:00');
    expect(options[2].target, DateTime(2026, 9, 1, 21));
    expect(options[3].target, DateTime(2026, 9, 2, 9));
  });

  test('evening drops Tonight, keeps Tomorrow morning', () {
    final options = buildSnoozeOptions(DateTime(2026, 9, 1, 22, 30));
    expect(label(options), 'In 10 minutes|In 1 hour|Tomorrow morning');
    expect(options[2].minutes, 630, reason: '22:30 -> next day 09:00');
  });

  test('21:00 sharp is already past Tonight', () {
    final options = buildSnoozeOptions(DateTime(2026, 9, 1, 21, 0));
    expect(label(options), 'In 10 minutes|In 1 hour|Tomorrow morning');
  });

  test('minute before Tonight rounds to one minute, never zero', () {
    final options = buildSnoozeOptions(DateTime(2026, 9, 1, 20, 59, 30));
    final tonight = options.firstWhere((o) => o.label == 'Tonight');
    expect(tonight.minutes, 1);
  });

  test('late night Tomorrow morning stays inside the server window', () {
    final options = buildSnoozeOptions(DateTime(2026, 9, 1, 0, 30));
    expect(label(options), 'In 10 minutes|In 1 hour|Tonight|Tomorrow morning');
    expect(options[2].minutes, 1230, reason: '00:30 -> 21:00 same day');
    expect(options[3].minutes, 1950, reason: '00:30 -> next day 09:00');
    for (final option in options) {
      expect(option.minutes, inInclusiveRange(1, 10080));
    }
  });
}
