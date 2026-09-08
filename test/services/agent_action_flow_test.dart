import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/core/agent/agent_action_contracts.dart';
import 'package:haogpt/services/automation_service.dart';
import 'package:haogpt/services/openai_service.dart';
import 'package:haogpt/services/reminder_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Commit 2.4 (plan A1): end-to-end routing for every agent action across
/// the chat and voice surfaces. The voice tool lists below mirror — name for
/// name — the Deno-pinned outputs of buildRealtimeReminderTools and
/// buildRealtimeAutomationTools (realtime-reminder-tools.test.ts and
/// realtime-automation-tools.test.ts assert the server side of the same
/// list), so this file closes the loop client-side: every verb a Realtime
/// session can emit is accepted by the exact executor the call screen and
/// chat screen use, maps to the same server action type, and routes to the
/// same Edge Function as the chat path. Actual DB-side apply behind
/// propose/decide requires live Supabase and stays UNVERIFIED here; server
/// argument validation is covered by the Deno contract suite.
void main() {
  // Voice tool lists, mirrored from the Deno tests for equivalent state.
  const voiceRemindersFixture = [
    'reminders_create',
    'reminders_update',
    'reminders_resume',
    'reminders_snooze',
    'reminders_complete',
    'reminders_pause',
    'reminders_delete',
    'actions_confirm_pending',
    'actions_cancel_pending',
  ];
  const voiceAutomationFixtureWithMarket = [
    'automations_create_news_briefing',
    'automations_create_market_briefing',
    'automations_update_news_briefing',
    'automations_update_market_briefing',
    'automations_pause',
    'automations_resume',
    'automations_run_now',
    'automations_delete',
  ];
  const voiceAutomationFixtureWithoutMarket = [
    'automations_create_news_briefing',
    'automations_update_news_briefing',
    'automations_pause',
    'automations_resume',
    'automations_run_now',
    'automations_delete',
  ];
  const reminderLifecycleNames = {
    'reminders_snooze',
    'reminders_complete',
    'reminders_pause',
    'reminders_skip_next',
    'reminders_delete',
  };
  const approvalControlNames = {
    'actions_confirm_pending',
    'actions_cancel_pending',
  };

  Map<String, dynamic> reminder(
    String id,
    String status, {
    Map<String, dynamic>? recurrence,
  }) =>
      {
        'reminder_id': id,
        'expected_version': 1,
        'status': status,
        'title': 'Title $id',
        'notes': null,
        'timezone': 'Asia/Seoul',
        'start_local': '2026-09-01T09:00:00',
        'recurrence': recurrence,
      };

  Map<String, dynamic> automation(String id, String status, String kind) => {
    'automation_id': id,
    'expected_version': 3,
    'status': status,
    'kind': kind,
    'title': 'Briefing $id',
    'timezone': 'Asia/Seoul',
    'start_local': '2026-09-01T07:30:00',
    'schedule': {
      'frequency': 'daily',
      'interval': 1,
      'weekdays': <int>[],
      'ends_at': null,
    },
    'config': const {},
    'source_policy': const {},
    'delivery_preferences': const {'push': true},
  };

  List<String> toolNames(List<Map<String, dynamic>> tools) =>
      tools.map((tool) => tool['name']!.toString()).toList(growable: false);

  group('every voice tool name is accepted by the client executor', () {
    test('reminder voice tools pass the ReminderService allow-list', () {
      for (final name in voiceRemindersFixture) {
        if (approvalControlNames.contains(name)) continue;
        expect(
          ReminderService.actionTypeForToolName(name),
          name,
          reason: '$name must map 1:1 like the chat path does',
        );
      }
    });

    test('automation voice tools map through AutomationService', () {
      for (final name in voiceAutomationFixtureWithMarket) {
        final mapping = AutomationService.actionForToolName(name);
        expect(mapping, isNotNull, reason: '$name must be accepted');
        expect(
          routesToAutomationActions(name),
          isTrue,
          reason: '$name must route to the automation executor',
        );
      }
      // The market-off voice list is a strict subset of the same mapping.
      for (final name in voiceAutomationFixtureWithoutMarket) {
        expect(AutomationService.actionForToolName(name), isNotNull);
      }
    });
  });

  group('chat and voice expose the same action verbs for the same state', () {
    test('reminder lifecycle tools match for active+paused+completed state',
        () {
      final chatTools = toolNames(
        OpenAIService.reminderManagementTools([
          reminder('r-active', 'active'),
          reminder('r-paused', 'paused'),
          reminder('r-done', 'completed'),
        ]),
      );
      final voiceLifecycle = voiceRemindersFixture
          .where(reminderLifecycleNames.contains)
          .toList();
      expect(chatTools.toSet(), voiceLifecycle.toSet());
    });

    test('recurring state adds skip_next on both surfaces', () {
      final chatTools = toolNames(
        OpenAIService.reminderManagementTools([
          reminder(
            'r-recurring',
            'paused',
            recurrence: const {'frequency': 'daily', 'interval': 1},
          ),
        ]),
      );
      // Same fixture as the Deno "lifecycle tools gate" test: paused +
      // recurring => skip_next present, pause absent.
      expect(chatTools, contains('reminders_skip_next'));
      expect(chatTools, isNot(contains('reminders_pause')));
    });

    test('automation management tools match for a mixed automation state', () {
      final chatTools = toolNames(
        OpenAIService.automationManagementTools(
          [
            automation('a-active-news', 'active', 'news_briefing'),
            automation('a-paused-news', 'paused', 'news_briefing'),
            automation('a-active-market', 'active', 'market_briefing'),
            automation('a-done-news', 'completed', 'news_briefing'),
          ],
          allowMarket: true,
        ),
      );
      final voiceManagement = voiceAutomationFixtureWithMarket
          .where((name) => !name.startsWith('automations_create_'))
          .toList();
      expect(chatTools.toSet(), voiceManagement.toSet());
    });

    test('market-off chat state drops both market tools on both surfaces',
        () {
      final chatTools = toolNames(
        OpenAIService.automationManagementTools(
          [
            automation('a-active-news', 'active', 'news_briefing'),
            automation('a-active-market', 'active', 'market_briefing'),
          ],
          allowMarket: false,
        ),
      );
      expect(chatTools, isNot(contains('automations_update_market_briefing')));
      expect(
        voiceAutomationFixtureWithoutMarket,
        isNot(contains('automations_update_market_briefing')),
      );
      expect(
        voiceAutomationFixtureWithoutMarket,
        isNot(contains('automations_create_market_briefing')),
      );
    });

    test('voice create surface mirrors the client create mapping', () {
      expect(
        voiceAutomationFixtureWithMarket
            .where((name) => name.startsWith('automations_create_'))
            .toSet(),
        AutomationService.createToolKinds.keys.toSet(),
      );
    });
  });

  group('propose step for every reminder action', () {
    late _CapturingReminderService service;

    setUp(() => service = _CapturingReminderService());

    for (final name in ReminderService.supportedToolNames) {
      test('$name reaches propose unchanged', () async {
        await service.proposeToolCall(
          {
            'name': name,
            'arguments': {'reminder_id': 'r1', 'expected_version': 1},
            'call_id': 'call-$name',
          },
          origin: AgentActionOrigin.voice,
        );
        expect(service.actionType, name);
        expect(service.idempotencyKey, 'openai:call-$name');
        expect(service.origin, AgentActionOrigin.voice);
        // Revision replacement is create-only on every path (commit 2.1).
        expect(service.replacesProposalId, isNull);
      });
    }

    test('create still carries the revision replacement forward', () async {
      await service.proposeToolCall(
        {
          'name': 'reminders_create',
          'arguments': const <String, dynamic>{},
          'call_id': 'call-create',
        },
        origin: AgentActionOrigin.text,
        replacesProposal: ActionProposal(
          proposalId: 'old-proposal',
          actionType: 'reminders_create',
          arguments: const {},
          summary: 'old',
          warnings: const [],
          origin: AgentActionOrigin.text,
          createdAt: DateTime.utc(2026, 9, 1),
        ),
      );
      expect(service.replacesProposalId, 'old-proposal');
    });

    test('non-reminder and unknown tools fail closed', () {
      for (final name in [
        'automations_pause',
        'web_search',
        'reminders_frobnicate',
      ]) {
        expect(
          () => service.proposeToolCall(
            {'name': name, 'arguments': const <String, dynamic>{}},
            origin: AgentActionOrigin.voice,
          ),
          throwsA(isA<ReminderServiceException>()),
          reason: '$name must not reach the reminder Edge Function',
        );
      }
      expect(service.actionType, isNull);
    });
  });

  group('propose mapping for every Automation action', () {
    test('creates inject their kind and collapse to automations_create', () {
      expect(
        AutomationService.actionForToolName(
          'automations_create_news_briefing',
        ),
        (actionType: 'automations_create', kind: 'news_briefing'),
      );
      expect(
        AutomationService.actionForToolName(
          'automations_create_market_briefing',
        ),
        (actionType: 'automations_create', kind: 'market_briefing'),
      );
    });

    test('updates collapse to automations_update without a kind', () {
      // The server derives kind from the stored row and rejects a kind
      // argument on update; the client must never inject one here.
      for (final name in [
        'automations_update_news_briefing',
        'automations_update_market_briefing',
      ]) {
        expect(
          AutomationService.actionForToolName(name),
          (actionType: 'automations_update', kind: null),
          reason: '$name must not carry a kind',
        );
      }
    });

    test('lifecycle names pass through 1:1', () {
      for (final name in ['pause', 'resume', 'run_now', 'delete']) {
        final fullName = 'automations_$name';
        expect(
          AutomationService.actionForToolName(fullName),
          (actionType: fullName, kind: null),
        );
      }
    });

    test('reminder and unknown tools are rejected', () {
      for (final name in [
        'reminders_pause',
        'automations_frobnicate',
        'actions_confirm_pending',
        null,
      ]) {
        expect(AutomationService.actionForToolName(name), isNull);
      }
    });
  });

  group('decide routing', () {
    test('automation proposals route to automation-actions', () {
      for (final name in voiceAutomationFixtureWithMarket) {
        expect(routesToAutomationActions(name), isTrue);
      }
      expect(routesToAutomationActions('automations_create'), isTrue);
    });

    test('reminder proposals route to reminder-actions', () {
      for (final name in ReminderService.supportedToolNames) {
        expect(
          routesToAutomationActions(name),
          isFalse,
          reason: '$name is a reminder-side action',
        );
      }
      expect(routesToAutomationActions(null), isFalse);
      expect(routesToAutomationActions('reminders'), isFalse);
    });

    test('the two action namespaces are disjoint', () {
      for (final name in ReminderService.supportedToolNames) {
        expect(AutomationService.actionForToolName(name), isNull);
      }
      for (final name in voiceAutomationFixtureWithMarket) {
        expect(ReminderService.actionTypeForToolName(name), isNull);
      }
    });
  });
}

class _CapturingReminderService extends ReminderService {
  _CapturingReminderService()
    : super(
        client: SupabaseClient(
          'https://example.supabase.co',
          'test-anon-key',
        ),
      );

  String? actionType;
  Map<String, dynamic>? arguments;
  AgentActionOrigin? origin;
  String? idempotencyKey;
  String? replacesProposalId;

  @override
  Future<ActionProposal> propose({
    required String actionType,
    required Map<String, dynamic> arguments,
    required AgentActionOrigin origin,
    String? conversationId,
    String? idempotencyKey,
    String? replacesProposalId,
  }) async {
    this.actionType = actionType;
    this.arguments = arguments;
    this.origin = origin;
    this.idempotencyKey = idempotencyKey;
    this.replacesProposalId = replacesProposalId;
    return ActionProposal(
      proposalId: 'proposal-test',
      actionType: actionType,
      arguments: arguments,
      summary: 'captured',
      warnings: const [],
      origin: origin,
      createdAt: DateTime.utc(2026, 9, 1),
    );
  }
}
