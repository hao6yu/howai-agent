import {
  assert,
  assertEquals,
} from "https://deno.land/std@0.224.0/assert/mod.ts";

import {
  buildRealtimeReminderTools,
  type RealtimeReminder,
  realtimeReminderContext,
} from "./realtime-reminder-tools.ts";

const reminder = (
  id: string,
  status: RealtimeReminder["status"],
): RealtimeReminder => ({
  id,
  title: `Reminder ${id}`,
  notes: null,
  timezone: "America/Chicago",
  start_local: "2026-07-17T08:00:00",
  recurrence_rule: null,
  status,
  version: 2,
});

Deno.test("voice always offers create and only relevant management tools", () => {
  const tools = buildRealtimeReminderTools([
    reminder("active", "active"),
    reminder("paused", "paused"),
    reminder("done", "completed"),
  ]);
  assertEquals(
    tools.map((tool) => tool.name),
    [
      "reminders_create",
      "reminders_update",
      "reminders_resume",
      "reminders_snooze",
      "reminders_complete",
      "reminders_pause",
      "reminders_delete",
      "actions_confirm_pending",
      "actions_cancel_pending",
    ],
  );
  const reminderEnums = tools.flatMap((tool) => {
    const properties = (tool.parameters as Record<string, unknown>)
      ?.properties as Record<string, unknown> | undefined;
    const id = properties?.reminder_id as Record<string, unknown> | undefined;
    return (id?.enum as string[] | undefined) ?? [];
  });
  assert(reminderEnums.includes("active"));
  assert(reminderEnums.includes("paused"));
  assert(!reminderEnums.includes("done"));
});

Deno.test("lifecycle tools gate per status and recurrence like the chat tools", () => {
  const recurring: RealtimeReminder = {
    ...reminder("weekly", "paused"),
    recurrence_rule: { frequency: "weekly", interval: 1, weekdays: [1] },
  };
  const pausedOnly = buildRealtimeReminderTools([
    reminder("paused", "paused"),
    recurring,
  ]);
  const pausedNames = pausedOnly.map((tool) => tool.name);
  assert(!pausedNames.includes("reminders_pause"));
  assert(pausedNames.includes("reminders_skip_next"));
  assert(pausedNames.includes("reminders_resume"));
  const skipNext = pausedOnly.find((tool) =>
    tool.name === "reminders_skip_next"
  );
  assertEquals(
    ((skipNext?.parameters as Record<string, unknown>)?.properties as Record<
      string,
      unknown
    >)["reminder_id"],
    { type: "string", enum: ["weekly"] },
  );

  const activeOnly = buildRealtimeReminderTools([reminder("active", "active")]);
  const activeNames = activeOnly.map((tool) => tool.name);
  assert(!activeNames.includes("reminders_resume"));
  assert(!activeNames.includes("reminders_skip_next"));
  assert(activeNames.includes("reminders_pause"));

  const snooze = pausedOnly.find((tool) => tool.name === "reminders_snooze");
  assertEquals(
    (snooze?.parameters as Record<string, unknown>)?.required,
    ["reminder_id", "expected_version", "snooze_minutes"],
  );
});

Deno.test("voice with no saved reminders exposes only safe proposal creation", () => {
  const tools = buildRealtimeReminderTools([]);
  assertEquals(tools.map((tool) => tool.name), [
    "reminders_create",
    "actions_confirm_pending",
    "actions_cancel_pending",
  ]);
  assertEquals(
    realtimeReminderContext([]),
    "The user has no active or paused reminders.",
  );
});

Deno.test("voice confirmation tools require the exact pending proposal id", () => {
  const tools = buildRealtimeReminderTools([]);
  const confirm = tools.find((tool) => tool.name === "actions_confirm_pending");
  const cancel = tools.find((tool) => tool.name === "actions_cancel_pending");
  assertEquals(
    (confirm?.parameters as Record<string, unknown>)?.required,
    ["proposal_id"],
  );
  assertEquals(
    (cancel?.parameters as Record<string, unknown>)?.required,
    ["proposal_id", "intent"],
  );
});

Deno.test("trusted reminder context excludes completed reminders", () => {
  const context = realtimeReminderContext([
    reminder("active", "active"),
    reminder("done", "completed"),
  ]);
  assert(context.includes("active"));
  assert(!context.includes("done"));
  assert(context.includes('"version":2'));
});
