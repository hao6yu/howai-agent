import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/models/generated_automation.dart';

/// Commit 2.1 (plan A1): the bounded Automation state handed to the chat
/// management tools. Shape must mirror the create-argument contract the
/// server normalizes, plus id/version/status for optimistic concurrency.
void main() {
  GeneratedAutomation build({
    GeneratedAutomationStatus status = GeneratedAutomationStatus.active,
    GeneratedAutomationKind kind = GeneratedAutomationKind.newsBriefing,
    GeneratedAutomationFrequency frequency =
        GeneratedAutomationFrequency.daily,
    DateTime? endsAt,
  }) =>
      GeneratedAutomation(
        id: 'automation-1',
        userId: 'user-1',
        kind: kind,
        title: 'Morning brief',
        status: status,
        version: 4,
        timezone: 'Asia/Seoul',
        startLocal: DateTime(2026, 9, 1, 7, 30, 5),
        schedule: GeneratedAutomationSchedule(
          frequency: frequency,
          interval: 2,
          weekdays: const [1, 3, 5],
          endsAt: endsAt,
        ),
        nextRunAt: DateTime.utc(2026, 9, 2, 22, 30),
        config: const {
          'topics': ['AI'],
          'item_count': 5,
          'region': null,
          'language': 'auto',
          'summary_style': 'concise',
        },
        sourcePolicy: const {
          'preferred_domains': [],
          'excluded_domains': [],
          'freshness_hours': 24,
          'require_primary_sources': true,
        },
        deliveryPreferences: const {'push': true},
        createdAt: DateTime.utc(2026, 8, 1),
        updatedAt: DateTime.utc(2026, 8, 2),
      );

  test('context carries id, version, and status for optimistic concurrency',
      () {
    final context = build().agentManagementContext();
    expect(context['automation_id'], 'automation-1');
    expect(context['expected_version'], 4);
    expect(context['status'], 'active');
    expect(context['kind'], 'news_briefing');
  });

  test('start_local is echoed as a bare local timestamp without offset', () {
    final context = build().agentManagementContext();
    expect(context['start_local'], '2026-09-01T07:30:05');
    expect(context['start_local'].toString(), isNot(contains('Z')));
    expect(context['timezone'], 'Asia/Seoul');
  });

  test('schedule round-trips frequency names the server stores', () {
    final weekly = build(
      frequency: GeneratedAutomationFrequency.weekly,
      endsAt: DateTime.utc(2026, 12, 31),
    ).agentManagementContext()['schedule'] as Map;
    expect(weekly['frequency'], 'weekly');
    expect(weekly['interval'], 2);
    expect(weekly['weekdays'], [1, 3, 5]);
    expect(weekly['ends_at'], '2026-12-31T00:00:00.000Z');

    final openEnded = build().agentManagementContext()['schedule'] as Map;
    expect(openEnded.containsKey('ends_at'), isTrue);
    expect(openEnded['ends_at'], isNull);

    final once = build(
      frequency: GeneratedAutomationFrequency.once,
    ).agentManagementContext()['schedule'] as Map;
    expect(once['frequency'], 'once');

    final marketDays = build(
      kind: GeneratedAutomationKind.marketBriefing,
      frequency: GeneratedAutomationFrequency.marketDays,
    ).agentManagementContext();
    expect(marketDays['kind'], 'market_briefing');
    expect(
      (marketDays['schedule'] as Map)['frequency'],
      'market_days',
    );
  });

  test('config, source policy, and delivery pass through verbatim', () {
    final context = build().agentManagementContext();
    expect(context['config'], build().config);
    expect(context['source_policy'], build().sourcePolicy);
    expect(context['delivery_preferences'], const {'push': true});
  });
}
