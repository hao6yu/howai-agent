import {
  assert,
  assertEquals,
} from "https://deno.land/std@0.224.0/assert/mod.ts";

import {
  buildRealtimeAutomationTools,
  type RealtimeAutomation,
  realtimeAutomationContext,
} from "./realtime-automation-tools.ts";

const automation = (
  id: string,
  kind: RealtimeAutomation["kind"],
  status: RealtimeAutomation["status"],
): RealtimeAutomation => ({
  id,
  kind,
  title: `Briefing ${id}`,
  status,
  version: 3,
  timezone: "America/Chicago",
  start_local: "2026-07-17T07:00:00",
  schedule_rule: { frequency: "daily", interval: 1, weekdays: [] },
  config: {},
  source_policy: {},
  delivery_preferences: { push: true },
});

const idsFor = (
  tools: readonly Readonly<Record<string, unknown>>[],
  name: string,
): string[] => {
  const tool = tools.find((candidate) => candidate.name === name);
  const properties = (tool?.parameters as Record<string, unknown>)
    ?.properties as Record<string, unknown>;
  return ((properties?.automation_id as Record<string, unknown>)
    ?.enum as string[]) ?? [];
};

Deno.test("voice create tools follow market capability", () => {
  const newsOnly = buildRealtimeAutomationTools([], { allowMarket: false });
  assertEquals(newsOnly.map((tool) => tool.name), [
    "automations_create_news_briefing",
  ]);
  const withMarket = buildRealtimeAutomationTools([], { allowMarket: true });
  assertEquals(withMarket.map((tool) => tool.name), [
    "automations_create_news_briefing",
    "automations_create_market_briefing",
  ]);
});

Deno.test("management tools gate on status and kind", () => {
  const tools = buildRealtimeAutomationTools([
    automation("news-active", "news_briefing", "active"),
    automation("news-paused", "news_briefing", "paused"),
    automation("market-active", "market_briefing", "active"),
    automation("news-completed", "news_briefing", "completed"),
  ], { allowMarket: true });
  const names = tools.map((tool) => tool.name);
  assert(names.includes("automations_pause"));
  assert(names.includes("automations_resume"));
  assert(names.includes("automations_run_now"));
  assert(names.includes("automations_delete"));
  assert(names.includes("automations_update_news_briefing"));
  assert(names.includes("automations_update_market_briefing"));

  // Pause lists only active rows; resume only paused; completed is excluded
  // from every list except delete.
  assertEquals(idsFor(tools, "automations_pause"), [
    "news-active",
    "market-active",
  ]);
  assertEquals(idsFor(tools, "automations_resume"), ["news-paused"]);
  assertEquals(idsFor(tools, "automations_update_news_briefing"), [
    "news-active",
    "news-paused",
  ]);
  assert(idsFor(tools, "automations_delete").includes("news-completed"));
});

Deno.test("completed-only Automation offers delete but never pause/resume", () => {
  const tools = buildRealtimeAutomationTools(
    [automation("done", "news_briefing", "completed")],
    { allowMarket: true },
  );
  const names = tools.map((tool) => tool.name);
  assertEquals(idsFor(tools, "automations_delete"), ["done"]);
  assert(!names.includes("automations_pause"));
  assert(!names.includes("automations_resume"));
  assert(!names.includes("automations_run_now"));
  assert(!names.includes("automations_update_news_briefing"));
});

Deno.test("market capability off drops every market-scoped tool", () => {
  const tools = buildRealtimeAutomationTools([
    automation("market-active", "market_briefing", "active"),
  ], { allowMarket: false });
  const names = tools.map((tool) => tool.name);
  assert(!names.includes("automations_create_market_briefing"));
  assert(!names.includes("automations_update_market_briefing"));
  // A market row still makes the generic lifecycle tools available.
  assert(names.includes("automations_pause"));
});

Deno.test("all management schemas are strict with the two id/version keys", () => {
  const tools = buildRealtimeAutomationTools(
    [automation("news-active", "news_briefing", "active")],
    { allowMarket: true },
  );
  for (const tool of tools) {
    const parameters = tool.parameters as Record<string, unknown>;
    assertEquals(parameters.additionalProperties, false);
    const required = parameters.required as string[];
    for (const key of required) {
      assert(
        (parameters.properties as Record<string, unknown>).hasOwnProperty(key),
        `${String(tool.name)} requires undeclared ${key}`,
      );
    }
  }
});

Deno.test("trusted Automation context echoes state and never completed rows leak management verbs", () => {
  const context = realtimeAutomationContext([
    automation("news-active", "news_briefing", "active"),
  ]);
  assert(context.includes('"automation_id":"news-active"'));
  assert(context.includes('"expected_version":3'));
  assert(context.includes("must never be read aloud"));
  assertEquals(
    realtimeAutomationContext([]),
    "The user has no saved Automations to manage right now. Automations deliver generated news or market briefings on a schedule and always require approval.",
  );
});
