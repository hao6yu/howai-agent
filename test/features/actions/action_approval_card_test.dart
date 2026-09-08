import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/core/agent/agent_action_contracts.dart';
import 'package:haogpt/features/actions/presentation/action_approval_card.dart';

void main() {
  ActionProposal proposal() => ActionProposal(
        proposalId: 'proposal-1',
        actionType: 'reminders_create',
        arguments: const {
          'title': 'Take medication',
          'timezone': 'America/Chicago',
        },
        summary: 'Every weekday at 8:00 AM',
        warnings: const ['Starts tomorrow'],
        origin: AgentActionOrigin.text,
        createdAt: DateTime.utc(2026, 7, 15),
      );

  testWidgets('requires an explicit approval or rejection', (tester) async {
    var approved = false;
    var rejected = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ActionApprovalCard(
            proposal: proposal(),
            onApprove: () => approved = true,
            onReject: () => rejected = true,
          ),
        ),
      ),
    );

    expect(find.text('Every weekday at 8:00 AM'), findsOneWidget);
    expect(find.text('Starts tomorrow'), findsOneWidget);
    expect(approved, isFalse);

    await tester.tap(find.text('Create'));
    expect(approved, isTrue);

    await tester.tap(find.text('Cancel'));
    expect(rejected, isTrue);
  });

  testWidgets('disables decisions while an action is executing',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ActionApprovalCard(
            proposal: proposal(),
            isBusy: true,
            onApprove: () {},
            onReject: () {},
          ),
        ),
      ),
    );

    final approve = tester.widget<FilledButton>(
      find.byWidgetPredicate((widget) => widget is FilledButton),
    );
    final reject = tester.widget<TextButton>(
      find.byWidgetPredicate((widget) => widget is TextButton),
    );
    expect(approve.onPressed, isNull);
    expect(reject.onPressed, isNull);
  });

  testWidgets('stays content-sized inside a confirmation dialog', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: FilledButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => Dialog(
                    child: ActionApprovalCard(
                      proposal: proposal(),
                      onApprove: () {},
                      onReject: () {},
                    ),
                  ),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(tester.getSize(find.byType(Card)).height, lessThan(420));
  });

  testWidgets('shows compact Automation scope and delivery details',
      (tester) async {
    final automation = ActionProposal(
      proposalId: 'automation-1',
      actionType: 'automations_create',
      arguments: const {
        'kind': 'news_briefing',
        'title': 'Morning AI briefing',
        'timezone': 'America/Chicago',
        'schedule_rule': {
          'frequency': 'daily',
          'interval': 1,
          'weekdays': <int>[],
          'ends_at': null,
        },
        'config': {
          'topics': ['AI', 'robotics'],
          'item_count': 5,
        },
        'delivery_preferences': {'push': true},
      },
      summary: 'News briefing: Morning AI briefing',
      warnings: const ['Unverified runs are withheld.'],
      origin: AgentActionOrigin.text,
      createdAt: DateTime.utc(2026, 7, 16),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ActionApprovalCard(
            proposal: automation,
            onApprove: () {},
            onReject: () {},
          ),
        ),
      ),
    );

    expect(find.text('News briefing'), findsOneWidget);
    expect(find.text('AI, robotics'), findsOneWidget);
    expect(find.text('Daily'), findsOneWidget);
    expect(find.text('Push notification + history'), findsOneWidget);
  });

  testWidgets('labels a one-time Automation without implying recurrence',
      (tester) async {
    final automation = ActionProposal(
      proposalId: 'automation-once',
      actionType: 'automations_create',
      arguments: const {
        'kind': 'news_briefing',
        'title': 'Today’s market news',
        'timezone': 'America/Chicago',
        'schedule_rule': {
          'frequency': 'once',
          'interval': 1,
          'weekdays': <int>[],
          'ends_at': null,
        },
        'config': {
          'topics': ['financial markets'],
          'item_count': 5,
        },
        'delivery_preferences': {'push': true},
      },
      summary: 'News briefing: Today’s market news',
      warnings: const [],
      origin: AgentActionOrigin.text,
      createdAt: DateTime.utc(2026, 7, 16),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ActionApprovalCard(
            proposal: automation,
            onApprove: () {},
            onReject: () {},
          ),
        ),
      ),
    );

    expect(find.text('One time'), findsOneWidget);
    expect(find.text('Daily'), findsNothing);
  });

  // Commit 2.2 (plan A1): every lifecycle proposal the chat and voice agent
  // can raise now has a distinct button label and icon, and deletions stay
  // destructive. Labels/icons come from the proposal's server-validated
  // action_type, never from model prose.
  group('management proposals', () {
    const cases = <String, (String, IconData, bool)>{
      'reminders_snooze': ('Snooze', Icons.snooze_outlined, false),
      'reminders_complete': ('Complete', Icons.check_circle_outline, false),
      'reminders_pause': ('Pause', Icons.pause_circle_outline, false),
      'reminders_skip_next': ('Skip', Icons.skip_next_outlined, false),
      'reminders_delete': ('Delete', Icons.delete_outline, true),
      'reminders_resume': ('Resume', Icons.play_circle_outline, false),
      'automations_pause': ('Pause', Icons.pause_circle_outline, false),
      'automations_resume': ('Resume', Icons.play_circle_outline, false),
      'automations_run_now': ('Run now', Icons.play_circle_outline, false),
      'automations_update': ('Save changes', Icons.edit_outlined, false),
      'automations_delete': ('Delete', Icons.delete_outline, true),
    };

    ActionProposal lifecycle(String actionType) => ActionProposal(
          proposalId: 'proposal-$actionType',
          actionType: actionType,
          arguments: const {'reminder_id': 'r1', 'expected_version': 2},
          summary: 'Snooze “Rest” until 21:30',
          warnings: const [],
          origin: AgentActionOrigin.voice,
          createdAt: DateTime.utc(2026, 9, 1),
        );

    for (final entry in cases.entries) {
      testWidgets('${entry.key}: label, icon, and destructive styling',
          (tester) async {
        final (label, icon, destructive) = entry.value;
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: ActionApprovalCard(
                proposal: lifecycle(entry.key),
                onApprove: () {},
                onReject: () {},
              ),
            ),
          ),
        );

        expect(find.text(label), findsOneWidget);
        expect(find.byIcon(icon), findsOneWidget);
        final scheme =
            Theme.of(tester.element(find.byType(ActionApprovalCard)))
                .colorScheme;
        final button = tester.widget<FilledButton>(
          find.byWidgetPredicate((widget) => widget is FilledButton),
        );
        final background = button.style?.backgroundColor?.resolve(const {});
        if (destructive) {
          expect(
            background,
            scheme.error,
            reason: '${entry.key} must render the destructive confirm',
          );
        } else {
          expect(background, isNull);
        }
      });
    }
  });
}
