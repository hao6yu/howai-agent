import 'package:flutter/material.dart';

/// Shared presentation mapping for agent action proposals (plan A1,
/// commit 2.2). Chat's ActionApprovalCard and the voice call approval
/// panel render the same action vocabulary, so label and icon decisions
/// live here once instead of drifting between the two surfaces.
///
/// The mapping keys off `ActionProposal.actionType`, which is produced by
/// the Edge Functions (never by model prose), so an unknown verb here is
/// a wiring bug rather than a runtime string the agent invented.

IconData agentActionIcon(String actionType) {
  switch (actionType) {
    case 'reminders_snooze':
      return Icons.snooze_outlined;
    case 'reminders_complete':
      return Icons.check_circle_outline;
    case 'reminders_pause':
    case 'automations_pause':
      return Icons.pause_circle_outline;
    case 'reminders_skip_next':
      return Icons.skip_next_outlined;
    case 'reminders_delete':
    case 'automations_delete':
      return Icons.delete_outline;
    case 'reminders_resume':
    case 'automations_resume':
    case 'automations_run_now':
      return Icons.play_circle_outline;
    case 'reminders_update':
    case 'automations_update':
      return Icons.edit_outlined;
    default:
      return actionType.startsWith('automations_')
          ? Icons.auto_awesome_outlined
          : Icons.notification_add_outlined;
  }
}

/// Label for the affirmative button. Deletions keep the plain verb but are
/// styled destructively by the consumer (see [agentActionIsDestructive]).
String agentActionApprovalLabel(String actionType) {
  switch (actionType) {
    case 'reminders_create':
    case 'automations_create':
      return 'Create';
    case 'reminders_update':
    case 'automations_update':
      return 'Save changes';
    case 'reminders_resume':
    case 'automations_resume':
      return 'Resume';
    case 'reminders_pause':
    case 'automations_pause':
      return 'Pause';
    case 'automations_run_now':
      return 'Run now';
    case 'reminders_snooze':
      return 'Snooze';
    case 'reminders_skip_next':
      return 'Skip';
    case 'reminders_complete':
      return 'Complete';
    case 'reminders_delete':
    case 'automations_delete':
      return 'Delete';
    default:
      return 'Approve';
  }
}

bool agentActionIsDestructive(String actionType) =>
    actionType == 'reminders_delete' || actionType == 'automations_delete';

/// Uppercase verb subtitle shown under the card title (e.g. `SNOOZE`).
String agentActionKindLabel(String actionType) => actionType
    .replaceFirst('reminders_', '')
    .replaceFirst('automations_', '')
    .replaceAll('_', ' ')
    .toUpperCase();
