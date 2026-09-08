import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/core/agent/agent_action_contracts.dart';
import 'package:haogpt/services/openai_service.dart';
import 'package:haogpt/services/reminder_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Commit 2.1 (plan A1): strict management tool exposure + proposal routing.
/// Server-side contracts for these actions are covered by the Deno suite;
/// this file pins the client half: gating, schemas, and the tool-call
/// allow-list in ReminderService.
void main() {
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

  Map<String, dynamic> automation(
    String id,
    String status,
    String kind,
  ) =>
      {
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
        'config': kind == 'news_briefing'
            ? const {
                'topics': ['AI'],
                'item_count': 5,
                'region': null,
                'language': 'auto',
                'summary_style': 'concise',
              }
            : const {
                'session': 'close',
                'scope': 'us_market',
                'symbols': <String>[],
                'focus': null,
              },
        'source_policy': const {
          'preferred_domains': <String>[],
          'excluded_domains': <String>[],
          'freshness_hours': 24,
          'require_primary_sources': true,
        },
        'delivery_preferences': const {'push': true},
      };

  List<String> toolNames(List<Map<String, dynamic>> tools) =>
      tools.map((tool) => tool['name']!.toString()).toList(growable: false);

  /// Every object schema in a strict tool must forbid undeclared keys and
  /// every required key must exist in properties. Mirrors the server's
  /// rejectUnknownKeys behaviour so the model can never send a payload the
  /// backend would drop.
  void expectStrictSchema(Object? schema, String label) {
    if (schema is! Map) return;
    if (schema['type'] == 'object') {
      expect(
        schema['additionalProperties'],
        isFalse,
        reason: '$label must set additionalProperties:false',
      );
      final properties = schema['properties'] as Map?;
      for (final required
          in (schema['required'] as List? ?? const []).cast<String>()) {
        expect(
          properties?.containsKey(required),
          isTrue,
          reason: '$label declares required "$required" without a property',
        );
      }
    }
    for (final entry in (schema['properties'] as Map? ?? const {}).entries) {
      expectStrictSchema(entry.value, '$label.${entry.key}');
    }
  }

  group('reminder management tools', () {
    test('no reminders exposes no lifecycle tools', () {
      expect(OpenAIService.reminderManagementTools(const []), isEmpty);
    });

    test('active non-recurring reminder exposes snooze/complete/delete/pause',
        () {
      final tools = OpenAIService.reminderManagementTools([
        reminder('r1', 'active'),
      ]);
      expect(
        toolNames(tools),
        containsAll(<String>[
          'reminders_snooze',
          'reminders_complete',
          'reminders_delete',
          'reminders_pause',
        ]),
      );
      expect(toolNames(tools), isNot(contains('reminders_skip_next')));
    });

    test('paused-only list drops pause; recurring list adds skip_next', () {
      final tools = OpenAIService.reminderManagementTools([
        reminder(
          'r2',
          'paused',
          recurrence: const {'frequency': 'daily', 'interval': 1},
        ),
      ]);
      expect(toolNames(tools), isNot(contains('reminders_pause')));
      expect(toolNames(tools), contains('reminders_skip_next'));
    });

    test('every reminder lifecycle schema is strict with a non-empty enum',
        () {
      final tools = OpenAIService.reminderManagementTools([
        reminder(
          'r1',
          'active',
          recurrence: const {'frequency': 'daily', 'interval': 1},
        ),
      ]);
      for (final tool in tools) {
        expect(tool['strict'], isTrue, reason: '${tool['name']} strict');
        expect(tool['name'], startsWith('reminders_'));
        final parameters = tool['parameters']!;
        expectStrictSchema(parameters, '${tool['name']}.parameters');
        final idEnum = ((parameters as Map)['properties'] as Map)['reminder_id']
            as Map;
        expect(
          (idEnum['enum'] as List),
          isNotEmpty,
          reason: '${tool['name']} enum must not be empty',
        );
      }
    });

    test('pause enum lists only active ids; skip_next only recurring ids', () {
      final reminders = [
        reminder('active-1', 'active'),
        reminder(
          'paused-recurring',
          'paused',
          recurrence: const {'frequency': 'daily', 'interval': 1},
        ),
        reminder('paused-plain', 'paused'),
      ];
      final byName = {
        for (final tool in OpenAIService.reminderManagementTools(reminders))
          tool['name']: tool,
      };
      expect(
        ((byName['reminders_pause']!['parameters'] as Map)['properties']
                as Map)['reminder_id']['enum'],
        ['active-1'],
      );
      expect(
        ((byName['reminders_skip_next']!['parameters'] as Map)['properties']
                as Map)['reminder_id']['enum'],
        ['paused-recurring'],
      );
    });
  });

  group('automation management tools', () {
    test('no automations exposes no management tools', () {
      expect(OpenAIService.automationManagementTools(const []), isEmpty);
    });

    test('completed-only list exposes delete alone', () {
      final tools = OpenAIService.automationManagementTools(
        [automation('a1', 'completed', 'news_briefing')],
        allowMarket: true,
      );
      expect(toolNames(tools), ['automations_delete']);
    });

    test(
      'mixed states gate pause/resume/run_now/update per status and kind',
      () {
        final tools = OpenAIService.automationManagementTools([
          automation('a-active-news', 'active', 'news_briefing'),
          automation('a-paused-news', 'paused', 'news_briefing'),
          automation('a-paused-market', 'paused', 'market_briefing'),
          automation('a-completed-news', 'completed', 'news_briefing'),
        ]);
        expect(
          toolNames(tools),
          containsAll(<String>[
            'automations_pause',
            'automations_resume',
            'automations_run_now',
            'automations_delete',
            'automations_update_news_briefing',
          ]),
        );
        // Market capability is off by default: no market update tool even
        // though a paused market Automation exists.
        expect(toolNames(tools), isNot(contains('automations_update_market_briefing')));

        final byName = {
          for (final tool in tools) tool['name']: tool,
        };
        List<String> ids(String tool) =>
            (((byName[tool]!['parameters'] as Map)['properties'] as Map)
                    ['automation_id'] as Map)['enum']
                .cast<String>();
        expect(ids('automations_pause'), ['a-active-news']);
        expect(ids('automations_resume'), ['a-paused-news', 'a-paused-market']);
        expect(ids('automations_run_now'), [
          'a-active-news',
          'a-paused-news',
          'a-paused-market',
        ]);
        expect(ids('automations_delete'),
            ['a-active-news', 'a-paused-news', 'a-paused-market', 'a-completed-news']);
        expect(ids('automations_update_news_briefing'),
            ['a-active-news', 'a-paused-news']);
      },
    );

    test('market capability adds the market update tool for market rows', () {
      final tools = OpenAIService.automationManagementTools(
        [automation('m1', 'paused', 'market_briefing')],
        allowMarket: true,
      );
      expect(toolNames(tools), contains('automations_update_market_briefing'));
      expect(
        toolNames(tools),
        isNot(contains('automations_update_news_briefing')),
      );
    });

    test('every automation management schema is strict with non-empty enums',
        () {
      final tools = OpenAIService.automationManagementTools(
        [
          automation('a1', 'active', 'news_briefing'),
          automation('m1', 'active', 'market_briefing'),
        ],
        allowMarket: true,
      );
      for (final tool in tools) {
        expect(tool['strict'], isTrue, reason: '${tool['name']} strict');
        final parameters = tool['parameters']!;
        expectStrictSchema(parameters, '${tool['name']}.parameters');
        final idEnum = ((parameters as Map)['properties'] as Map)
            ['automation_id'] as Map;
        expect(
          (idEnum['enum'] as List),
          isNotEmpty,
          reason: '${tool['name']} enum must not be empty',
        );
      }
    });
  });

  group('ReminderService.proposeToolCall allow-list', () {
    test('supports the create, update, resume and lifecycle tool names',
        () async {
      final service = _CapturingReminderService();
      for (final name in const [
        'reminders_create',
        'reminders_update',
        'reminders_resume',
        'reminders_snooze',
        'reminders_complete',
        'reminders_pause',
        'reminders_skip_next',
        'reminders_delete',
      ]) {
        final proposal = await service.proposeToolCall(
          {
            'name': name,
            'call_id': 'call-$name',
            'arguments': {'reminder_id': 'r1', 'expected_version': 2},
          },
          origin: AgentActionOrigin.text,
        );
        expect(proposal.actionType, name);
        expect(service.lastActionType, name, reason: '$name must pass the gate');
        expect(service.lastIdempotencyKey, 'openai:call-$name');
        service.reset();
      }
    });

    test('unknown and automation tools are rejected before any network call',
        () async {
      final service = _CapturingReminderService();
      for (final name in ['reminders_frobnicate', 'automations_pause']) {
        expect(
          () => service.proposeToolCall(
            {'name': name, 'arguments': const <String, dynamic>{}},
            origin: AgentActionOrigin.text,
          ),
          throwsA(
            isA<ReminderServiceException>().having(
              (error) => error.message,
              'message',
              'Unsupported reminder tool call.',
            ),
          ),
          reason: '$name must not reach the backend through this service',
        );
        expect(service.lastActionType, isNull);
      }
    });

    test('replaces_proposal_id is forwarded for create only', () async {
      final service = _CapturingReminderService();
      final draft = ActionProposal(
        proposalId: 'proposal-1',
        actionType: 'reminders_create',
        arguments: const {},
        summary: 'draft',
        warnings: const [],
        origin: AgentActionOrigin.text,
        createdAt: DateTime.utc(2026, 9, 1),
      );
      await service.proposeToolCall(
        {
          'name': 'reminders_create',
          'arguments': const {'title': 'x'},
        },
        origin: AgentActionOrigin.text,
        replacesProposal: draft,
      );
      expect(service.lastReplacesProposalId, 'proposal-1');
      service.reset();
      await service.proposeToolCall(
        {
          'name': 'reminders_update',
          'arguments': const {'reminder_id': 'r1', 'expected_version': 2},
        },
        origin: AgentActionOrigin.text,
        replacesProposal: draft,
      );
      expect(service.lastReplacesProposalId, isNull);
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

  String? lastActionType;
  String? lastIdempotencyKey;
  String? lastReplacesProposalId;

  void reset() {
    lastActionType = null;
    lastIdempotencyKey = null;
    lastReplacesProposalId = null;
  }

  @override
  Future<ActionProposal> propose({
    required String actionType,
    required Map<String, dynamic> arguments,
    required AgentActionOrigin origin,
    String? conversationId,
    String? idempotencyKey,
    String? replacesProposalId,
  }) async {
    lastActionType = actionType;
    lastIdempotencyKey = idempotencyKey;
    lastReplacesProposalId = replacesProposalId;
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
