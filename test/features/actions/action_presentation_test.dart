import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/features/actions/presentation/action_presentation.dart';

/// Commit 2.2 (plan A1): one mapping drives the chat card and the voice
/// call panel, so the whole supported action vocabulary must be covered
/// here rather than drifting between two widgets.
void main() {
  test('every server action verb has a verb-shaped confirm label', () {
    const expected = {
      'reminders_create': 'Create',
      'automations_create': 'Create',
      'reminders_update': 'Save changes',
      'automations_update': 'Save changes',
      'reminders_resume': 'Resume',
      'automations_resume': 'Resume',
      'reminders_pause': 'Pause',
      'automations_pause': 'Pause',
      'automations_run_now': 'Run now',
      'reminders_snooze': 'Snooze',
      'reminders_skip_next': 'Skip',
      'reminders_complete': 'Complete',
      'reminders_delete': 'Delete',
      'automations_delete': 'Delete',
    };
    for (final entry in expected.entries) {
      expect(
        agentActionApprovalLabel(entry.key),
        entry.value,
        reason: entry.key,
      );
    }
  });

  test('unknown verbs fall back to a neutral Approve label', () {
    expect(agentActionApprovalLabel('reminders_teleport'), 'Approve');
    expect(agentActionIcon('reminders_teleport'), Icons.notification_add_outlined);
    expect(agentActionIcon('automations_teleport'), Icons.auto_awesome_outlined);
    expect(agentActionIsDestructive('reminders_teleport'), isFalse);
  });

  test('lifecycle verbs get distinct icons', () {
    final icons = <String, IconData>{};
    for (final actionType in const [
      'reminders_snooze',
      'reminders_complete',
      'reminders_pause',
      'reminders_skip_next',
      'reminders_delete',
      'reminders_resume',
      'reminders_create',
      'reminders_update',
      'automations_pause',
      'automations_resume',
      'automations_run_now',
      'automations_delete',
      'automations_create',
      'automations_update',
    ]) {
      icons[actionType] = agentActionIcon(actionType);
    }
    // Time and lifecycle verbs must not share one generic bell glyph.
    expect(icons['reminders_snooze'], Icons.snooze_outlined);
    expect(icons['reminders_skip_next'], Icons.skip_next_outlined);
    expect(icons['reminders_delete'], Icons.delete_outline);
    expect(icons['automations_delete'], Icons.delete_outline);
    expect(icons['reminders_pause'], isNot(icons['reminders_resume']));
    expect(icons['reminders_pause'], isNot(icons['reminders_create']));
    expect(icons['automations_run_now'], Icons.play_circle_outline);
    expect(agentActionIsDestructive('reminders_delete'), isTrue);
    expect(agentActionIsDestructive('automations_delete'), isTrue);
  });

  test('kind label strips the namespace and uppercases the verb', () {
    expect(agentActionKindLabel('reminders_skip_next'), 'SKIP NEXT');
    expect(agentActionKindLabel('automations_run_now'), 'RUN NOW');
    expect(agentActionKindLabel('reminders_create'), 'CREATE');
  });
}
