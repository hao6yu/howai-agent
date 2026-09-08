import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/agent/agent_action_contracts.dart';
import '../models/generated_automation.dart';

class AutomationServiceException implements Exception {
  const AutomationServiceException(this.message);
  final String message;
  @override
  String toString() => message;
}

class AutomationService {
  AutomationService({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;
  String? _capabilityUserId;
  bool _cachedAvailable = false;
  bool _cachedMarketAvailable = false;

  bool get marketBriefingsAvailable => _cachedMarketAvailable;

  Future<List<GeneratedAutomation>> fetchAutomations() async {
    final user = _client.auth.currentUser;
    if (user == null || user.isAnonymous) {
      throw const AutomationServiceException(
        'Sign in to create and manage Automations.',
      );
    }
    try {
      final rows = await _client
          .from('automations')
          .select()
          .eq('user_id', user.id)
          .order('next_run_at');
      return rows
          .map(
            (row) => GeneratedAutomation.fromJson(
              Map<String, dynamic>.from(row),
            ),
          )
          .toList(growable: false);
    } catch (error) {
      throw AutomationServiceException(_friendlyError(error));
    }
  }

  Future<bool> checkAvailability({bool force = false}) async {
    final user = _client.auth.currentUser;
    if (user == null || user.isAnonymous) return false;
    if (!force && _capabilityUserId == user.id) return _cachedAvailable;
    try {
      final response = await _client.functions.invoke(
        'automation-actions',
        body: const {'operation': 'capabilities'},
      ).timeout(const Duration(seconds: 12));
      final data = _map(response.data);
      _capabilityUserId = user.id;
      _cachedAvailable = data['automations'] == true;
      _cachedMarketAvailable = data['market_automations'] == true;
      return _cachedAvailable;
    } catch (_) {
      // A temporary network or function failure must not disable Automations
      // for the rest of this signed-in session. Leave the result uncached so
      // the next message can retry the capability check.
      _capabilityUserId = null;
      _cachedAvailable = false;
      _cachedMarketAvailable = false;
      return false;
    }
  }

  /// Automation tool names the client forwards, with the server action type
  /// and (create tools only) the kind each name injects (plan A1, commits
  /// 2.1/2.4). Shared so tool exposure, the voice executor, and propose
  /// routing agree on one mapping; the Edge Function still validates.
  static const createToolKinds = {
    'automations_create_news_briefing': 'news_briefing',
    'automations_create_market_briefing': 'market_briefing',
  };
  static const managementToolActions = {
    'automations_update_news_briefing': 'automations_update',
    'automations_update_market_briefing': 'automations_update',
    'automations_pause': 'automations_pause',
    'automations_resume': 'automations_resume',
    'automations_run_now': 'automations_run_now',
    'automations_delete': 'automations_delete',
  };

  /// The action type and injected kind for an Automation tool call, or null
  /// when the tool is not an Automation action.
  static ({String actionType, String? kind})? actionForToolName(
    String? toolName,
  ) {
    final createKind = createToolKinds[toolName];
    if (createKind != null) {
      return (actionType: 'automations_create', kind: createKind);
    }
    final managementAction = managementToolActions[toolName];
    if (managementAction != null) {
      return (actionType: managementAction, kind: null);
    }
    return null;
  }

  Future<ActionProposal> proposeToolCall(
    Map<String, dynamic> toolCall, {
    required AgentActionOrigin origin,
    String? conversationId,
    ActionProposal? replacesProposal,
  }) async {
    _requireSignedInUser();
    final toolName = toolCall['name']?.toString();
    // Create tools carry the kind; management tool names map onto the
    // server action types (plan A1, commit 2.1). The per-kind update tool
    // names collapse to `automations_update` — the server derives kind
    // from the stored row and must not receive a kind argument.
    final arguments = _map(toolCall['arguments']);
    final mapping = actionForToolName(toolName);
    if (mapping == null) {
      throw const AutomationServiceException('Unsupported Automation tool.');
    }
    final actionType = mapping.actionType;
    final kind = mapping.kind;
    if (kind != null) {
      arguments['kind'] = kind;
    }
    final callId = toolCall['call_id']?.toString().trim();
    try {
      final response = await _client.functions.invoke(
        'automation-actions',
        body: {
          'operation': 'propose',
          'action_type': actionType,
          'arguments': arguments,
          'origin': origin.name,
          'conversation_id': conversationId,
          'idempotency_key': callId == null || callId.isEmpty
              ? 'app:$actionType:${DateTime.now().toUtc().microsecondsSinceEpoch}'
              : 'openai:$callId',
          'replaces_proposal_id':
              actionType == 'automations_create' &&
                      replacesProposal?.actionType == 'automations_create'
                  ? replacesProposal?.proposalId
                  : null,
        },
      ).timeout(const Duration(seconds: 15));
      return ActionProposal.fromJson(_map(_map(response.data)['proposal']));
    } catch (error) {
      throw AutomationServiceException(_friendlyError(error));
    }
  }

  Future<ActionProposal> propose({
    required String actionType,
    required Map<String, dynamic> arguments,
    AgentActionOrigin origin = AgentActionOrigin.text,
    String? conversationId,
    String? idempotencyKey,
  }) async {
    _requireSignedInUser();
    const supported = {
      'automations_update',
      'automations_pause',
      'automations_resume',
      'automations_run_now',
      'automations_delete',
    };
    if (!supported.contains(actionType)) {
      throw const AutomationServiceException(
        'Unsupported Automation action.',
      );
    }
    try {
      final response = await _client.functions.invoke(
        'automation-actions',
        body: {
          'operation': 'propose',
          'action_type': actionType,
          'arguments': arguments,
          'origin': origin.name,
          'conversation_id': conversationId,
          'idempotency_key': idempotencyKey ??
              'app:$actionType:${DateTime.now().toUtc().microsecondsSinceEpoch}',
        },
      ).timeout(const Duration(seconds: 15));
      return ActionProposal.fromJson(_map(_map(response.data)['proposal']));
    } catch (error) {
      throw AutomationServiceException(_friendlyError(error));
    }
  }

  Future<ActionResult?> decide({
    required ActionProposal proposal,
    required AgentActionDecision decision,
    required AgentActionOrigin channel,
  }) async {
    _requireSignedInUser();
    try {
      final response = await _client.functions.invoke(
        'automation-actions',
        body: {
          'operation': 'decide',
          'proposal_id': proposal.proposalId,
          'decision': decision.name,
          'channel': channel.name,
        },
      ).timeout(const Duration(seconds: 15));
      if (decision == AgentActionDecision.rejected) return null;
      return ActionResult.fromJson(_map(_map(response.data)['result']));
    } catch (error) {
      throw AutomationServiceException(_friendlyError(error));
    }
  }

  void _requireSignedInUser() {
    final user = _client.auth.currentUser;
    if (user == null || user.isAnonymous) {
      throw const AutomationServiceException(
        'Sign in to create and manage Automations.',
      );
    }
  }

  static Map<String, dynamic> _map(dynamic value) {
    if (value is! Map) {
      throw const AutomationServiceException(
        'The Automation service returned invalid data.',
      );
    }
    return Map<String, dynamic>.from(value);
  }

  static String _friendlyError(Object error) {
    if (error is FunctionException) {
      final details = error.details;
      if (details is Map && details['error'] is String) {
        return details['error'] as String;
      }
      return error.reasonPhrase ??
          'The Automation action could not be completed.';
    }
    if (error is AutomationServiceException) return error.message;
    return 'The Automation action could not be completed. Please try again.';
  }
}
