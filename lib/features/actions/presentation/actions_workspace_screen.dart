import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../../../core/agent/agent_action_contracts.dart';
import '../../../models/generated_automation.dart';
import '../../../models/reminder.dart';
import '../../../providers/reminder_provider.dart';
import '../../../providers/push_notification_provider.dart';
import '../../../generated/app_localizations.dart';
import 'action_approval_card.dart';
import 'automation_edit_dialog.dart';
import 'generated_automation_edit_dialog.dart';

enum _ReminderMenuAction {
  edit,
  snooze,
  complete,
  pause,
  resume,
  skipNext,
  delete,
}

/// One manual snooze choice (plan A2, commit 2.5). Minutes are computed
/// from the device clock at build time; the server applies the offset to
/// the reminder's own next occurrence in that reminder's timezone, so
/// the manual picker stays simple and the model path ("snooze until
/// tomorrow at 9" via `reminders_snooze`) stays authoritative.
@visibleForTesting
enum SnoozeKind { tenMinutes, oneHour, tonight, tomorrowMorning }

@visibleForTesting
class SnoozeOption {
  const SnoozeOption({
    required this.kind,
    required this.label,
    required this.minutes,
    required this.target,
  });

  /// Stable identity used to pick the localized label at render time, so
  /// the pure minute-math builder below stays free of BuildContext.
  final SnoozeKind kind;

  /// Canonical English label. Retained for the existing minute-math test and
  /// as a stable identity; the sheet renders the localized label via [kind].
  final String label;
  final int minutes;
  final DateTime target;
}

String snoozeKindLabel(AppLocalizations l10n, SnoozeKind kind) {
  switch (kind) {
    case SnoozeKind.tenMinutes:
      return l10n.snoozeTenMinutes;
    case SnoozeKind.oneHour:
      return l10n.snoozeOneHour;
    case SnoozeKind.tonight:
      return l10n.snoozeTonight;
    case SnoozeKind.tomorrowMorning:
      return l10n.snoozeTomorrowMorning;
  }
}

@visibleForTesting
List<SnoozeOption> buildSnoozeOptions(DateTime now) {
  int minutesUntil(DateTime target) {
    final minutes = target.difference(now).inMinutes;
    if (minutes < 1) return 1;
    // Same 1..10080 window the reminder-actions Edge Function enforces.
    if (minutes > 10080) return 10080;
    return minutes;
  }

  final options = <SnoozeOption>[
    SnoozeOption(
      kind: SnoozeKind.tenMinutes,
      label: 'In 10 minutes',
      minutes: 10,
      target: now.add(const Duration(minutes: 10)),
    ),
    SnoozeOption(
      kind: SnoozeKind.oneHour,
      label: 'In 1 hour',
      minutes: 60,
      target: now.add(const Duration(hours: 1)),
    ),
  ];
  if (now.hour < 21) {
    final tonight = DateTime(now.year, now.month, now.day, 21);
    options.add(
      SnoozeOption(
        kind: SnoozeKind.tonight,
        label: 'Tonight',
        minutes: minutesUntil(tonight),
        target: tonight,
      ),
    );
  }
  final tomorrowMorning = DateTime(now.year, now.month, now.day + 1, 9);
  options.add(
    SnoozeOption(
      kind: SnoozeKind.tomorrowMorning,
      label: 'Tomorrow morning',
      minutes: minutesUntil(tomorrowMorning),
      target: tomorrowMorning,
    ),
  );
  return options;
}

enum _GeneratedAutomationMenuAction {
  edit,
  runNow,
  pause,
  resume,
  delete,
}

class ActionsWorkspaceScreen extends StatefulWidget {
  const ActionsWorkspaceScreen({
    super.key,
    required this.onCreateInChat,
  });

  final VoidCallback onCreateInChat;

  @override
  State<ActionsWorkspaceScreen> createState() => _ActionsWorkspaceScreenState();
}

class _ActionsWorkspaceScreenState extends State<ActionsWorkspaceScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // A reminder can complete while this screen is closed. Always reconcile
      // with the server when the user opens Automations instead of showing cache.
      context.read<ReminderProvider>().ensureInitialized(force: true);
      context.read<PushNotificationProvider>().ensureInitialized();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.automationsTitle),
        actions: [
          Consumer<ReminderProvider>(
            builder: (context, provider, _) => provider.isAvailable
                ? IconButton(
                    tooltip: l10n.refreshTooltip,
                    onPressed: provider.refresh,
                    icon: const Icon(Icons.refresh_rounded),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
      body: Consumer2<ReminderProvider, PushNotificationProvider>(
        builder: (context, provider, pushProvider, _) {
          if (provider.isLoading &&
              provider.reminders.isEmpty &&
              provider.automations.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!provider.isAvailable) {
            return _UnavailableState(onCreateInChat: widget.onCreateInChat);
          }

          final active = provider.reminders
              .where((item) => item.status == ReminderStatus.active)
              .toList(growable: false);
          final paused = provider.reminders
              .where((item) => item.status == ReminderStatus.paused)
              .toList(growable: false);
          final completed = provider.reminders
              .where((item) => item.status == ReminderStatus.completed)
              .toList(growable: false);
          final activeAutomations = provider.automations
              .where(
                (item) => item.status == GeneratedAutomationStatus.active,
              )
              .toList(growable: false);
          final pausedAutomations = provider.automations
              .where(
                (item) => item.status == GeneratedAutomationStatus.paused,
              )
              .toList(growable: false);
          final completedAutomations = provider.automations
              .where(
                (item) => item.status == GeneratedAutomationStatus.completed,
              )
              .toList(growable: false);

          final upcomingEntries = <_WorkspaceEntry>[
            ...active.map(_WorkspaceEntry.reminder),
            ...activeAutomations.map(_WorkspaceEntry.automation),
          ]..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
          final pausedEntries = <_WorkspaceEntry>[
            ...paused.map(_WorkspaceEntry.reminder),
            ...pausedAutomations.map(_WorkspaceEntry.automation),
          ]..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
          final completedEntries = <_WorkspaceEntry>[
            ...completed.map(_WorkspaceEntry.reminder),
            ...completedAutomations.map(_WorkspaceEntry.automation),
          ]..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));

          return RefreshIndicator(
            onRefresh: provider.refresh,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                if (pushProvider.isAvailable && !pushProvider.canDeliver)
                  _PushNotificationBanner(
                    provider: pushProvider,
                    onOpenSettings: openAppSettings,
                  ),
                if (provider.errorMessage != null)
                  _ErrorBanner(message: provider.errorMessage!),
                if (provider.pendingProposals.isNotEmpty) ...[
                  _SectionTitle(
                    title: l10n.actionsWaitingForReview,
                    count: provider.pendingProposals.length,
                  ),
                  ...provider.pendingProposals.map(
                    (proposal) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ActionApprovalCard(
                        proposal: proposal,
                        onApprove: () => _decide(
                          provider,
                          proposal,
                          AgentActionDecision.approved,
                        ),
                        onReject: () => _decide(
                          provider,
                          proposal,
                          AgentActionDecision.rejected,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                if (upcomingEntries.isEmpty &&
                    pausedEntries.isEmpty &&
                    completedEntries.isEmpty &&
                    provider.pendingProposals.isEmpty)
                  _EmptyActions(onCreateInChat: widget.onCreateInChat)
                else ...[
                  if (upcomingEntries.isNotEmpty) ...[
                    _SectionTitle(
                      title: l10n.actionsUpcoming,
                      count: upcomingEntries.length,
                    ),
                    ...upcomingEntries.map(
                      (item) => _workspaceCard(provider, item),
                    ),
                  ],
                  if (pausedEntries.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _SectionTitle(
                      title: l10n.actionsPaused,
                      count: pausedEntries.length,
                    ),
                    ...pausedEntries.map(
                      (item) => _workspaceCard(provider, item),
                    ),
                  ],
                  if (completedEntries.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _SectionTitle(
                      title: l10n.actionsCompleted,
                      count: completedEntries.length,
                    ),
                    ...completedEntries.map(
                      (item) => _workspaceCard(provider, item),
                    ),
                  ],
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: widget.onCreateInChat,
                    icon: const Icon(Icons.chat_bubble_outline_rounded),
                    label: Text(l10n.createAnotherInChat),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _workspaceCard(ReminderProvider provider, _WorkspaceEntry entry) {
    final reminder = entry.reminder;
    return reminder != null
        ? _reminderCard(provider, reminder)
        : _automationCard(provider, entry.automation!);
  }

  Widget _automationCard(
    ReminderProvider provider,
    GeneratedAutomation automation,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isCompleted =
        automation.status == GeneratedAutomationStatus.completed;
    final date = DateFormat.yMMMd().add_jm().format(
          automation.nextRunAt.toLocal(),
        );
    final scope = automation.scopeLabel;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              isCompleted
                  ? Icons.check_circle_rounded
                  : automation.status == GeneratedAutomationStatus.paused
                      ? Icons.pause_circle_outline_rounded
                      : automation.kind == GeneratedAutomationKind.newsBriefing
                          ? Icons.newspaper_rounded
                          : Icons.show_chart_rounded,
              color: isCompleted
                  ? theme.colorScheme.outline
                  : theme.colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    automation.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      decoration:
                          isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isCompleted
                        ? l10n.automationLastRun(date)
                        : l10n.automationNextRun(date),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${automation.schedule.compactLabel} · ${automation.timezone}',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    scope.isEmpty
                        ? automation.kindLabel
                        : '${automation.kindLabel} · $scope',
                  ),
                ],
              ),
            ),
            PopupMenuButton<_GeneratedAutomationMenuAction>(
              tooltip: l10n.automationOptionsTooltip,
              onSelected: (action) =>
                  _handleAutomationMenuAction(provider, automation, action),
              itemBuilder: (_) => _automationMenuItems(automation),
            ),
          ],
        ),
      ),
    );
  }

  List<PopupMenuEntry<_GeneratedAutomationMenuAction>> _automationMenuItems(
    GeneratedAutomation automation,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return [
      if (automation.status != GeneratedAutomationStatus.completed)
        PopupMenuItem(
          value: _GeneratedAutomationMenuAction.edit,
          child: Text(l10n.edit),
        ),
      if (automation.status != GeneratedAutomationStatus.completed)
        PopupMenuItem(
          value: _GeneratedAutomationMenuAction.runNow,
          child: Text(l10n.actionRunNow),
        ),
      if (automation.status == GeneratedAutomationStatus.active)
        PopupMenuItem(
          value: _GeneratedAutomationMenuAction.pause,
          child: Text(l10n.pause),
        ),
      if (automation.status == GeneratedAutomationStatus.paused)
        PopupMenuItem(
          value: _GeneratedAutomationMenuAction.resume,
          child: Text(l10n.resume),
        ),
      const PopupMenuDivider(),
      PopupMenuItem(
        value: _GeneratedAutomationMenuAction.delete,
        child: Text(l10n.delete),
      ),
    ];
  }

  Future<void> _handleAutomationMenuAction(
    ReminderProvider provider,
    GeneratedAutomation automation,
    _GeneratedAutomationMenuAction action,
  ) async {
    final base = {
      'automation_id': automation.id,
      'expected_version': automation.version,
    };
    late final String actionType;
    late final Map<String, dynamic> arguments;

    switch (action) {
      case _GeneratedAutomationMenuAction.edit:
        final edit = await showGeneratedAutomationEditDialog(
          context: context,
          automation: automation,
        );
        if (edit == null) return;
        actionType = 'automations_update';
        arguments = {
          ...base,
          'title': edit.title,
          'timezone': automation.timezone,
          'start_local': _localTimestamp(edit.start),
          'schedule': {
            'frequency': _frequencyName(edit.frequency),
            'interval': edit.interval,
            'weekdays': edit.weekdays,
            'ends_at': edit.frequency == GeneratedAutomationFrequency.once
                ? null
                : automation.schedule.endsAt?.toIso8601String(),
          },
          'config': edit.config,
          'source_policy': automation.sourcePolicy,
          'delivery_preferences': automation.deliveryPreferences,
        };
        break;
      case _GeneratedAutomationMenuAction.runNow:
        actionType = 'automations_run_now';
        arguments = base;
        break;
      case _GeneratedAutomationMenuAction.pause:
        actionType = 'automations_pause';
        arguments = base;
        break;
      case _GeneratedAutomationMenuAction.resume:
        actionType = 'automations_resume';
        arguments = base;
        break;
      case _GeneratedAutomationMenuAction.delete:
        actionType = 'automations_delete';
        arguments = base;
        break;
    }

    try {
      final proposal = await provider.proposeAutomation(
        actionType: actionType,
        arguments: arguments,
      );
      if (!mounted) return;
      await _showApprovalDialog(provider, proposal);
    } catch (error) {
      _showError(error.toString());
    }
  }

  String _frequencyName(GeneratedAutomationFrequency frequency) {
    return switch (frequency) {
      GeneratedAutomationFrequency.once => 'once',
      GeneratedAutomationFrequency.daily => 'daily',
      GeneratedAutomationFrequency.weekly => 'weekly',
      GeneratedAutomationFrequency.marketDays => 'market_days',
    };
  }

  Widget _reminderCard(ReminderProvider provider, Reminder reminder) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isCompleted = reminder.status == ReminderStatus.completed;
    final date =
        DateFormat.yMMMd().add_jm().format(reminder.nextFireAt.toLocal());

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              isCompleted
                  ? Icons.check_circle_rounded
                  : reminder.status == ReminderStatus.paused
                      ? Icons.pause_circle_outline_rounded
                      : Icons.notifications_none_rounded,
              color: isCompleted
                  ? theme.colorScheme.outline
                  : theme.colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    reminder.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      decoration:
                          isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isCompleted
                        ? l10n.automationLastRun(date)
                        : l10n.automationNextRun(date),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (reminder.isRecurring) ...[
                    const SizedBox(height: 4),
                    Text(
                      '${reminder.recurrence!.compactLabel} · ${reminder.timezone}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                  if (reminder.notes?.trim().isNotEmpty ?? false) ...[
                    const SizedBox(height: 8),
                    Text(reminder.notes!),
                  ],
                  if (reminder.lastDeliveryNeedsAttention) ...[
                    const SizedBox(height: 8),
                    Text(
                      reminder.lastDeliveryStatus == 'no_devices'
                          ? l10n.deliveryNoDevices
                          : l10n.deliveryFailed,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            PopupMenuButton<_ReminderMenuAction>(
              tooltip: l10n.automationOptionsTooltip,
              onSelected: (action) =>
                  _handleMenuAction(provider, reminder, action),
              itemBuilder: (_) => _menuItems(reminder),
            ),
          ],
        ),
      ),
    );
  }

  List<PopupMenuEntry<_ReminderMenuAction>> _menuItems(Reminder reminder) {
    final l10n = AppLocalizations.of(context)!;
    return [
      if (reminder.status != ReminderStatus.completed)
        PopupMenuItem(
          value: _ReminderMenuAction.edit,
          child: Text(l10n.edit),
        ),
      if (reminder.status == ReminderStatus.active) ...[
        PopupMenuItem(
          value: _ReminderMenuAction.snooze,
          child: Text(l10n.actionSnooze),
        ),
        PopupMenuItem(
          value: _ReminderMenuAction.pause,
          child: Text(l10n.pause),
        ),
        if (reminder.isRecurring)
          PopupMenuItem(
            value: _ReminderMenuAction.skipNext,
            child: Text(l10n.actionSkipNext),
          ),
        PopupMenuItem(
          value: _ReminderMenuAction.complete,
          child: Text(l10n.actionComplete),
        ),
      ],
      if (reminder.status == ReminderStatus.paused)
        PopupMenuItem(
          value: _ReminderMenuAction.resume,
          child: Text(l10n.resume),
        ),
      const PopupMenuDivider(),
      PopupMenuItem(
        value: _ReminderMenuAction.delete,
        child: Text(l10n.delete),
      ),
    ];
  }

  Future<int?> _pickSnoozeMinutes(Reminder reminder) async {
    final l10n = AppLocalizations.of(context)!;
    final options = buildSnoozeOptions(DateTime.now());
    final timeFormat = DateFormat.jm();
    final selected = await showModalBottomSheet<SnoozeOption>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(l10n.snoozeSheetTitle(reminder.title)),
              subtitle: Text(l10n.snoozeSheetHint),
            ),
            for (final option in options)
              ListTile(
                leading: const Icon(Icons.snooze_outlined),
                title: Text(snoozeKindLabel(l10n, option.kind)),
                subtitle: Text(timeFormat.format(option.target)),
                onTap: () => Navigator.of(sheetContext).pop(option),
              ),
          ],
        ),
      ),
    );
    return selected?.minutes;
  }

  Future<void> _handleMenuAction(
    ReminderProvider provider,
    Reminder reminder,
    _ReminderMenuAction action,
  ) async {
    Map<String, dynamic>? arguments;
    String actionType;
    final base = {
      'reminder_id': reminder.id,
      'expected_version': reminder.version,
    };

    switch (action) {
      case _ReminderMenuAction.edit:
        final schedule = await _showEditDialog(reminder);
        if (schedule == null) return;
        actionType = 'reminders_update';
        arguments = {...base, ...schedule};
        break;
      case _ReminderMenuAction.snooze:
        actionType = 'reminders_snooze';
        final snoozeMinutes = await _pickSnoozeMinutes(reminder);
        if (snoozeMinutes == null) return;
        arguments = {...base, 'snooze_minutes': snoozeMinutes};
        break;
      case _ReminderMenuAction.complete:
        actionType = 'reminders_complete';
        arguments = base;
        break;
      case _ReminderMenuAction.pause:
        actionType = 'reminders_pause';
        arguments = base;
        break;
      case _ReminderMenuAction.resume:
        actionType = 'reminders_resume';
        arguments = base;
        break;
      case _ReminderMenuAction.skipNext:
        actionType = 'reminders_skip_next';
        arguments = base;
        break;
      case _ReminderMenuAction.delete:
        actionType = 'reminders_delete';
        arguments = base;
        break;
    }

    try {
      final proposal = await provider.propose(
        actionType: actionType,
        arguments: arguments,
      );
      if (!mounted) return;
      await _showApprovalDialog(provider, proposal);
    } catch (error) {
      _showError(error.toString());
    }
  }

  Future<Map<String, dynamic>?> _showEditDialog(Reminder reminder) async {
    final result = await showAutomationEditDialog(
      context: context,
      reminder: reminder,
    );
    if (result == null) return null;
    final schedule = reminder.scheduleArguments();
    schedule['title'] = result.title;
    schedule['notes'] = result.notes;
    schedule['start_local'] = _localTimestamp(result.start);
    schedule['recurrence'] = result.recurrence?.toJson();
    return schedule;
  }

  Future<void> _showApprovalDialog(
    ReminderProvider provider,
    ActionProposal proposal,
  ) {
    return showDialog<void>(
      context: context,
      builder: (_) => _ActionApprovalDialog(
        proposal: proposal,
        onDecision: (decision) => provider.decide(proposal, decision),
      ),
    );
  }

  Future<void> _decide(
    ReminderProvider provider,
    ActionProposal proposal,
    AgentActionDecision decision,
  ) async {
    try {
      final result = await provider.decide(proposal, decision);
      if (!mounted) return;
      if (decision == AgentActionDecision.approved &&
          proposal.actionType == 'reminders_create' &&
          result?.isSuccess == true) {
        await context.read<PushNotificationProvider>().enable();
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result?.displayMessage ??
                AppLocalizations.of(context)!.actionDismissed,
          ),
        ),
      );
    } catch (error) {
      _showError(error.toString());
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  String _localTimestamp(DateTime value) {
    String two(int number) => number.toString().padLeft(2, '0');
    return '${value.year.toString().padLeft(4, '0')}-'
        '${two(value.month)}-${two(value.day)}T${two(value.hour)}:'
        '${two(value.minute)}:00';
  }
}

class _ActionApprovalDialog extends StatefulWidget {
  const _ActionApprovalDialog({
    required this.proposal,
    required this.onDecision,
  });

  final ActionProposal proposal;
  final Future<ActionResult?> Function(AgentActionDecision) onDecision;

  @override
  State<_ActionApprovalDialog> createState() => _ActionApprovalDialogState();
}

class _ActionApprovalDialogState extends State<_ActionApprovalDialog> {
  bool _busy = false;

  Future<void> _decide(AgentActionDecision decision) async {
    setState(() => _busy = true);
    try {
      final result = await widget.onDecision(decision);
      if (decision == AgentActionDecision.approved &&
          widget.proposal.actionType == 'reminders_create' &&
          result?.isSuccess == true &&
          mounted) {
        await context.read<PushNotificationProvider>().enable();
      }
      if (!mounted) return;
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result?.displayMessage ??
                AppLocalizations.of(context)!.actionDismissed,
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: ActionApprovalCard(
          proposal: widget.proposal,
          isBusy: _busy,
          onApprove: () => _decide(AgentActionDecision.approved),
          onReject: () => _decide(AgentActionDecision.rejected),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        '$title  $count',
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
      ),
    );
  }
}

class _EmptyActions extends StatelessWidget {
  const _EmptyActions({required this.onCreateInChat});

  final VoidCallback onCreateInChat;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 96, horizontal: 24),
      child: Column(
        children: [
          Icon(
            Icons.notifications_none_rounded,
            size: 48,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 18),
          Text(
            AppLocalizations.of(context)!.noAutomationsTitle,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context)!.noAutomationsBody,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: onCreateInChat,
            icon: const Icon(Icons.chat_bubble_outline_rounded),
            label: Text(AppLocalizations.of(context)!.createInChat),
          ),
        ],
      ),
    );
  }
}

class _UnavailableState extends StatelessWidget {
  const _UnavailableState({required this.onCreateInChat});

  final VoidCallback onCreateInChat;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock_clock_outlined, size: 48),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.automationsBetaTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.automationsBetaBody,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: onCreateInChat,
              child: Text(AppLocalizations.of(context)!.backToChat),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(message),
    );
  }
}

class _PushNotificationBanner extends StatelessWidget {
  const _PushNotificationBanner({
    required this.provider,
    required this.onOpenSettings,
  });

  final PushNotificationProvider provider;
  final Future<bool> Function() onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.notifications_active_outlined,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  provider.isDenied
                      ? AppLocalizations.of(context)!.pushDisabledTitle
                      : AppLocalizations.of(context)!.pushBannerTitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  provider.errorMessage ??
                      AppLocalizations.of(context)!.pushBannerBody,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: provider.isLoading
                ? null
                : provider.isDenied
                    ? onOpenSettings
                    : provider.enable,
            child: provider.isLoading
                ? const SizedBox.square(
                    dimension: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    provider.isDenied
                        ? AppLocalizations.of(context)!.settings
                        : AppLocalizations.of(context)!.enableAction,
                  ),
          ),
        ],
      ),
    );
  }
}

class _WorkspaceEntry {
  const _WorkspaceEntry.reminder(Reminder value)
      : reminder = value,
        automation = null;

  const _WorkspaceEntry.automation(GeneratedAutomation value)
      : reminder = null,
        automation = value;

  final Reminder? reminder;
  final GeneratedAutomation? automation;

  DateTime get scheduledAt => reminder?.nextFireAt ?? automation!.nextRunAt;
}
