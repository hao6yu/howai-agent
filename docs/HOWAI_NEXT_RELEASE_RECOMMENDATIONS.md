# HowAI next release recommendations

Status: reviewed. An independent source-verification pass (2026-09-07)
re-checked the load-bearing claims against the code and upheld them; the
release shape in Section 6 was then revised per that review, and Section 7
adds an execution plan keyed to commit points.
Date: 2026-09-07
Baseline reviewed: `main` at `2.0.6+53` (last commit 2026-08-25, "latest version")

This document proposes what HowAI 2.1 (and a follow-on 2.2) should contain.
It is grounded in a read of the current Flutter client, the Supabase Edge
Functions, and the planning documents in `docs/`. Every recommendation names
the code it touches so it can be scoped quickly.

How this was produced, and what it is not:

- I read the source tree, the `docs/` plans, `CHANGELOG.md`, and recent git
  history. I did not run the app on a device or simulator.
- Items marked **verified** were confirmed by reading the exact lines cited.
  Items marked **from static reading** were found by search and should be
  re-checked before being treated as fact.
- I did not inspect live Supabase configuration, deployed model IDs, store
  offer configuration, or App Store Connect. Anything that depends on those is
  flagged.
- Counts (line numbers, occurrence counts) are approximate and come from
  `grep`/`wc` at the time of writing.

---

## 1. Executive summary

HowAI 2.0.x shipped a strong foundation: a server-owned model policy, a
propose/approve/execute action system, Realtime voice with barge-in and vision,
verified automations, and a rigorous sync layer. The app is now ahead of most
indie AI assistants on backend safety and behind them on a handful of everyday
chat conveniences.

Three themes for 2.1, in priority order:

1. **Fix the trust breakers first.** A verified data-loss bug in message
   deletion, dead pagination past 100 messages, no in-app account deletion,
   and an unconditional "first month free" claim. The first two ship
   immediately as a 2.0.7 hotfix (Section 6.1), independent of feature
   scoping; they are destroying local data and hiding history today.
   Section 2.
2. **Let the agent finish what the backend can already do.** The server
   supports eight reminder actions and five automation actions, but chat and
   voice can call only three. Document chunking exists, but retrieval is dead
   code. Section 3.1.
3. **Close the everyday chat gaps.** Stop generation, regenerate, edit and
   resend, retry on error, code-block copy, web-search sources, and
   conversation export. None exist today. Section 3.2.

A 2.2 release should then take HowAI to the operating system: share-sheet
target, Siri/App Intents and Android shortcuts, home widgets, and a real iPad
layout. None of these exist today (verified: no share extension, no Android
`SEND` intent filter, no widget or intents packages).

Suggested release shape is in Section 6; Section 7 turns it into phases with
commit points so the work lands in small, shippable batches.

---

## 2. Fix before shipping anything new (P0)

These are ordered by user harm. The first two are verified bugs in shipping
code and ship as a 2.0.7 hotfix (Section 6.1, Phase 0) without waiting for
feature scoping. Every day the deletion bug stays installed is another
silent loss of a user's history.

### 2.1 Deleting one message deletes every earlier message for the profile

**Verified.** `_deleteMessage` in `lib/screens/ai_chat_screen.dart` (around
line 3547) calls `deleteChatMessagesBefore(timestamp + 1 ms, profileId:)`.
That method in `lib/services/database_service.dart:1325` runs
`DELETE ... WHERE timestamp < ? AND profile_id = ?` with no conversation
filter. The code's own comment admits it: "The above deletes all messages
before the given timestamp, but we want to delete just this one."

The UI removes only the one row, so the loss is invisible until the
conversation reloads. The fix has two steps.

Step 1, stop the bleeding: add a `deleteChatMessageById` method, call it
from `_deleteMessage`, add a regression test proving sibling messages and
earlier conversations survive.

Step 2, give deletion coherent sync semantics. Verified:
`deleteChatMessagesBefore` writes no outbox tombstone — the outbox `delete`
operation exists only for the `conversation` entity
(`database_service.dart:1800-1824`) — so today's "deletion" removes local
rows while the server copy stays live and can resurrect on a full pull.
Step 2 must pick a policy, tombstone-and-enqueue for message deletes or an
explicit local-only delete, and implement it in `MessageService`/outbox so
one code path owns it. Step 1 is strict improvement and can ship the same
day; Step 2 rides the same hotfix.

### 2.2 History past 100 messages is unreachable

**Verified.** The initial fetch in `_loadMessagesForConversation` uses
`limit: 100` (`ai_chat_screen.dart:3451-3456`), but `_hasMore` is set from
`conversationMessages.length == _pageSize` where `_pageSize` is 50
(`ai_chat_screen.dart:159`, `:3528`). Any conversation with 100 or more
messages sets `_hasMore = false` on first load, so `_loadMoreMessages` never
fires. Fix: fetch `_pageSize` rows initially, or compare against the limit
actually used.

### 2.3 No in-app account deletion

**Verified.** `SupabaseService.deleteAccount()`
(`lib/services/supabase_service.dart:232-242`) only signs out, carries a
"requires additional server-side logic" comment, and has zero callers. There
is no deletion UI in Settings.

Apple's App Store Review Guidelines require apps that support account creation
to offer in-app account deletion. I am confident this requirement exists, but
verify the current guideline number and wording before citing it in a release
note. Google Play has a parallel data-deletion disclosure requirement.

Recommended shape: Settings → Account → Delete account, with a confirmation
that explains what is removed, a server-side Edge Function that deletes
`conversations`, `messages`, attachments, memories, reminders, automations,
push devices, and entitlement rows for the user, then deletes the auth user.
Entitlements purchased through the stores are not cancelled by this and the
copy should say so.

### 2.4 "First month free" is shown unconditionally

**Verified.** `subscription_screen.dart:539` prints
`firstMonthFree` inside every plan card with no eligibility check, and
`_buildTrialHighlight()` (`:963`, used at `:1247`) shows "Start free month
today" on the plans screen. Meanwhile `resolveDisplayedSubscriptionPrice`
(`:33-69`) strips introductory phases to show the recurring price.

If a returning subscriber is not eligible for the introductory offer, or if the
store offer is ever changed, this copy becomes a misleading price claim. Read
the introductory offer from `in_app_purchase` product details and show the
badge only when the store reports eligibility. I did not check the live store
offer configuration; do that first.

### 2.5 Smaller trust items

| Item | Where | Note |
| --- | --- | --- |
| Free user selects Deep thinking; override silently discarded | `ai_chat_screen.dart:1422` | Show the Pro lock inline instead of dropping it. Also persist the chosen level; it resets each launch (`:214`). Verified. |
| Legitimate content stripped from replies | `lib/services/chat_integration_helper.dart:100-140` | `_filterTechnicalContent` drops lines matching `workflow`, `web_search`, `file path`, `STEP \d+:` in all normal replies. From static reading. Any answer that says "workflow" or numbers its steps loses lines. |
| Personal test voice in production list | `lib/services/elevenlabs_service.dart:21` | `Haoziiiiiii` is in the shipped ElevenLabs voice list. Verified. |
| Old brand in user-visible strings | `ai_chat_screen.dart:6243`, `openai_service.dart:1722`, `:2006` | Share text "Shared from HaoGPT"; PPTX default author "HaoGPT". Verified. |
| Streamed rows render plain text, then flip to markdown | `ai_chat_screen.dart:2970-2972` | Visible reflow at the end of every streamed answer. From static reading. |

---

## 3. New feature ideas

Each idea lists what exists today, what to build, a rough size (S under a
week, M one to three weeks, L longer), and whether it should be Free or Pro.
Top picks for 2.1 are marked ★.

### 3.1 Agent and automations

**★ A1. Full reminder and automation control by chat and voice (S–M, Free for reminders, Pro for automations)**

Today the model can call only `reminders_create`, `reminders_update`,
`reminders_resume`, and the two `automations_create_*` tools
(`lib/services/openai_service.dart:193, 347, 415, 474, 582`). The backend
already supports complete, snooze, pause, skip-next, and delete for reminders
(`supabase/functions/reminder-actions/index.ts`) and update, pause, resume,
run-now, and delete for automations. Voice gets no automation tools at all
(`supabase/functions/realtime-session/index.ts:548-551`).

Build: add the missing strict tool definitions on both the chat and Realtime
paths, reuse the existing approval card and voice approval panel. "Pause my
morning briefing" is already a promise in `docs/M4_1_UI_AND_M4_5_AUTOMATIONS.md`
and does not work by voice today. This is the highest value-per-effort item in
the release.

**★ A2. Natural snooze and a snooze picker (S, Free)**

Snooze is hardcoded to 10 minutes
(`lib/features/actions/presentation/actions_workspace_screen.dart:551`). Add
a picker (10 min, 1 h, this evening, tomorrow morning) and accept "snooze
until tomorrow at 9" through the `reminders_snooze` tool from A1.

**A3. New automation templates on the existing worker (M each, Pro)**

The automation pipeline accepts only `newsBriefing` and `marketBriefing`
(`lib/models/generated_automation.dart`). The worker, verification, delivery,
and push infrastructure are generic. Candidate allowlisted templates that fit
the strict contract:

- **Daily plan**: today's reminders, next automation runs, and a short
  weather line. This is the "Daily Briefing" idea from the February 2026
  `1.2-project-plan`, now buildable in a weekend on the existing worker. Weather
  needs a provider; verify one before committing.
- **Goal check-in**: weekly, pulls `goal`-type memories from the Knowledge Hub
  and asks one question. Uses only user-owned data, so no source verification
  is needed.
- **Language practice**: daily prompt in a chosen language, reusing the
  translation stack.

Keep the template allowlist. Do not add arbitrary scheduled prompts; the 2.0
plan excluded them for good reason.

**A4. Export a reminder to the system calendar (S, Free)**

Calendar sync was excluded from 2.0. A one-way `.ics` file handed to the share
sheet needs no calendar permission, no connector, and works on both platforms.
Add "Add to calendar" on the reminder detail. Check that a maintained Dart
package produces valid recurrence rules for the ordinal-weekday cases the app
supports, or write the small RRULE serializer yourself.

**A5. Automation run history and "why was this withheld" (M, Pro)**

`automation_runs` stores claims, sources, verification results, and withheld
reasons. The M4.1 audit lists "M4.5 templates and run history" as a follow-up.
A run list per automation with status, sources used, and the verification
verdict turns a black box into something users trust.

### 3.2 Chat

**★ C1. Stop, regenerate, edit-and-resend, retry (M, Free)**

None exist (verified: no cancel path in `chat_input_widget.dart:735-780`,
no regenerate or edit in the message action menus, errors are snackbars with no
retry). The 300-second timeout is the only way to stop a response.

Build: a Stop button that cancels the stream and keeps the partial text, a
Regenerate action on the last assistant message, Edit on user messages that
truncates and resends, and an inline error row with Retry. The proxy already
keeps the usage reservation on cancelled streams, so cost accounting is
covered.

**★ C2. Web-search sources panel (M, Pro today)**

The proxy records `web_search_calls` and `web_search_citations_present`
(`supabase/functions/openai-proxy/index.ts`), and the voice path parses
citations only to strip them for speech. The chat UI shows nothing: no
"searching" state, no sources. Add a quiet "Searched the web" chip while the
tool runs and a collapsible sources list under the answer. This also makes
the free-search rollout legible when it ships.

**★ C3. Code blocks people can use (S–M, Free)**

Code blocks are a grey box (`chat_message_widget.dart` markdown stylesheet).
Add a copy button, a language label, and horizontal scrolling. Syntax
highlighting is optional; if you add it, pick a package after checking it is
maintained for the current Flutter version, since I cannot confirm package
status from here.

**★ C4. Share and export a conversation (S–M, Free with Pro for PDF)**

There is no conversation export. A 145-line `_shareMessage` with PDF
generation and native share exists but is never called
(`ai_chat_screen.dart:6128-6274`, `onShare: null` at `:3023`). The `printing`
package is a dependency but `Printing.*` is never invoked. Build: Share as
text or Markdown from the drawer menu, Export PDF using the existing generator,
and Print or Save to Files via `printing`.

**C5. Message feedback (S, Free)**

No thumbs up or down exists. A one-tap reaction stored as privacy-safe
telemetry (message id, model role, verdict, no content) would give the
GPT-5.6 rollout real signal alongside `scripts/run-gpt56-evals.mjs`.

**C6. Memory-aware starters (S–M, Free)**

The empty state has four fixed cards (`lib/widgets/chat_empty_state.dart`).
Rotate them and, for Pro users with memories, add one personalized starter
such as "Continue planning your trip" from a recent `goal` memory. Keep it to
one personalized card so the screen stays quiet.

**C7. Saved prompts and slash commands (S–M, Free)**

No prompt library or `/` triggers exist. `/remind`, `/image`, `/translate`,
and `/places` would map directly to tools that already exist, and a small
saved-prompts list fits under the `+` sheet.

**C8. Search that finds messages, not just conversations (M, Free)**

Drawer search filters the conversation list using title and body matches
(`lib/widgets/conversation_drawer.dart:117-189`) but shows no snippets and
cannot jump to a match. Add a snippet under matching conversations and an
in-conversation find bar. The `SUPABASE_FEATURES_ANALYSIS.md` note about
Postgres full-text search is the server half if you want cross-device search.

**C9. Folders or tags, and bulk actions (M, Free)**

`Conversation` has pin and archive but no tags, folder, or project
(`lib/models/conversation.dart`). The message multi-select UI is fully built
but `_selectionMode` is never set true (`ai_chat_screen.dart:190`). Add
simple tags first; folders can follow if tags prove insufficient.

**C10. Voice notes to memory (S–M, Free with Pro save)**

The dictation pipeline already records, transcribes, and inserts text. A
"Voice note" mode that transcribes, summarizes with the mini model, and offers
"Save to Knowledge Hub" delivers the "Voice-to-Text Notes" idea from the 1.2
plan with almost no new infrastructure.

### 3.3 Voice

**★ V1. Continue this chat by voice (M, Free within existing quotas)**

Voice sessions receive core, vision, and reminder instructions but no prior
chat history (`supabase/functions/realtime-session/index.ts:332-364`), and a
finished call always creates a new conversation
(`lib/screens/elevenlabs_call_screen.dart:1490-1527`). Users therefore cannot
say "let's talk about this" from an open chat.

Build: pass a bounded summary or the last N turns of the current conversation
into the session instructions, and append the transcript to that conversation
instead of a new one. This is the natural payoff of the "one assistant, two
interfaces" architecture the Medium draft describes, and it is a visible
differentiator.

**★ V2. Tap to share what the camera sees (S, Free)**

`_shareVisionFrame(requestResponse: true)` exists with its own "Looking at
what you shared" UI but has no call site; frames are sent only automatically
on speech start (`elevenlabs_call_screen.dart:288`). Add a shutter button in
the vision stage. One afternoon of work for a feature users will notice.

**V3. One voice settings surface (S, Pro)**

Realtime voices (Marin, Cedar) live only in a bottom sheet inside the call
screen (`elevenlabs_call_screen.dart:1050-1067`). The 1,383-line Voice
Settings screen is only about read-aloud TTS. Move the call voice into Voice
Settings and label the two sections clearly.

**V4. Live interpreter mode (M–L, Pro)**

The translation stack is deep and Realtime supports speech-to-speech. A
two-language interpreter mode (tap to switch speaker, the assistant repeats
in the other language) is a distinctive use of what already exists. Validate
latency and cost on a real device before committing; I have not measured
either.

**V5. Reconcile the two voice quota systems (S, engineering)**

Client SQLite enforces daily and weekly minute budgets
(`lib/services/voice_call_usage_service.dart:57-69`); the server enforces
per-session seconds and daily session counts
(`supabase/functions/_shared/realtime-voice-policy.ts:19-28`). Only the
server-side limits are tamper-proof. Decide which is authoritative and remove
the other before adding more voice features.

### 3.4 Knowledge and personalization

**K1. Make uploaded documents actually answer questions (M–L, Pro; target 2.1.x, not 2.1)**

Documents are chunked with overlap into `knowledge_source_chunks`
(`lib/services/knowledge_source_service.dart:26-28, 271-320`), but
`getRelevantChunksForPrompt` has zero callers (verified). Today only the
first three chunks are frozen into a memory item's text field
(`knowledge_hub_screen.dart:1155-1174`). Wire the retrieval function into the
chat context builder and show which document and chunk was used. Later,
Supabase `pgvector` embeddings can replace keyword scoring without changing
the UI. Note that for signed-in users the server-owned prompt policy injects
memory, so this needs a server-side counterpart in `howai-memory-context.ts`.
That counterpart is what moves this item to M–L: a client-only wire-up would
half-ship the feature for the signed-in majority, so K1 is pulled out of the
locked 2.1 scope (Section 6.2) and retargeted to 2.1.x.

**K2. Surface memory suggestions where they happen (S, Pro)**

Post-chat and post-call learning produce suggestions, and review exists
inside the Knowledge Hub screen (`knowledge_hub_screen.dart:471`). Nothing in
chat or the drawer says "HowAI learned 2 things, review?" A small badge on the
drawer's Knowledge Hub row and an inline card after a long conversation would
make personalization visible and controllable.

**K3. Either use the personality fields or remove them (S, Pro)**

`expertise`, `interests`, `backgroundStory`, `aiName`, `age`, and `gender`
are stored but not injected into the generated prompt
(`lib/models/ai_personality.dart:144-188`, verified). Users fill them in
expecting an effect. Inject the ones that matter, coordinating with the
server-owned `howai-prompt-policy.ts`, or drop the fields from the form.

**K4. Personality presets (S, Pro)**

The editor is dropdown-only with no starting points. Five presets built from
existing combinations (Coach, Tutor, Editor, Travel planner, Plain-spoken)
lower the barrier and cost nothing on the backend.

### 3.5 Platform and operating system (recommended for 2.2)

None of these exist today. I checked the Android manifest (only `MAIN` and
the OAuth `VIEW` intent filters), the iOS project (no extension targets),
and `pubspec.yaml` (no sharing-intent, widget, or intents packages).

**★ P1. Share into HowAI (M–L, Free)**

Share a URL, text, image, or PDF from any app and land in a new chat with the
attachment ready. This is how most people first use an assistant on a phone.
Needs an iOS Share Extension and an Android `SEND`/`SEND_MULTIPLE` intent
filter, plus a Flutter bridge. Packages exist for this; check maintenance
status on pub.dev before choosing one, since I cannot confirm it here. This
also delivers the "Smart Summarizer" idea from the 1.2 plan for free.

**P2. Siri, App Intents, and Android shortcuts (M–L, Free)**

"Ask HowAI", "Start a voice call", "New reminder" as system intents. Requires
native code on both platforms.

**P3. Home and lock screen widgets (M, Free)**

Next reminder, latest briefing headline, and a tap-to-ask button. Fits the
Automations story directly.

**P4. Real iPad and large-screen layout (M, Free)**

The iOS target allows iPad and Split View, but the app is a wide single
column. The 600-point tablet breakpoint is re-derived at roughly 15 call sites
with no shared constant; only five `LayoutBuilder` uses exist outside the
subscription screen. Build a two-pane shell (conversation list plus chat) and
one `Breakpoints` constant.

**P5. Respect system text size (S–M, Free)**

There are zero references to `MediaQuery.textScaler` or `textScaleFactor`
(verified). The app applies only its own 0.8–1.6 scale. Compose the system
scale with the in-app scale and clamp. The M4.1 audit already lists "platform
Dynamic Type integration later."

**P6. App icon quick actions (S, Free)**

New chat, Voice, Photo on long-press of the app icon. Small, cheap, and
visible.

### 3.6 Growth and retention

**G1. Contextual first-use tips instead of the dead tour (S–M)**

The showcase tour can never start: its gate `shouldShowShowcase()` is pinned
to exactly version 1.3.4 (`lib/services/feature_showcase_service.dart:12,41`)
while the app is at 2.0.6, and no caller starts the tour anyway (verified).
Replace it with three
one-time contextual tips: first Voice tap, first Automations visit, first
Knowledge Hub visit. This matches the 2.0 plan's onboarding intent.

**G2. Review prompt on both platforms (S)**

`lib/services/review_service.dart` is iOS only, fires once at exactly 20
assistant messages, and has hardcoded English copy. Add Android in-app review,
localize, and trigger after a positive moment such as a thumbs-up from C5.

**G3. Weekly recap notification (M, opt-in)**

"Your week with HowAI": conversations, reminders completed, memories learned.
Runs on the automation worker. Low priority; ship only if A3 lands first.

---

## 4. UI and UX improvements

Grouped by surface. These are polish items that do not need new backend work.

### 4.1 Composer and chat surface

- **Reduce composer density** (deferred item in `docs/UX_BACKLOG.md`).
  Progressive disclosure of secondary tools, thumb-reach check for right-side
  controls, and a first-session flow test.
- **Inline errors with Retry** replace red snackbars for failed responses.
  Today the placeholder row is silently removed on stream error.
- **Thinking level**: persist across launches, show Pro lock feedback
  (Section 2.5).
- **Image thumbnail tap in the composer does nothing** (empty callback at
  `chat_input_widget.dart:228-230`). Open the gallery preview.
- **Conversation title in the header.** The header shows the personality name
  and is not tappable. Show the conversation title and allow rename from
  there.
- **Timestamps** on long-press and day separators in long conversations.
- **Streaming markdown** rendered incrementally to avoid the plain-text to
  markdown flip.

### 4.2 Drawer and navigation

- **Sync status**: `lib/widgets/sync_status_indicator.dart` is built and
  unused. A subtle "Synced" or "Syncing" line in the drawer footer is enough.
- **Swipe actions** on conversation rows for archive and pin; the popup menu
  can stay for the rest.
- **Automations and Knowledge Hub** are reachable only from the drawer footer
  or a push deep link. Consider a badge count on those rows for pending
  approvals and suggestions.

### 4.3 Settings

- Add **Account** group: delete account (Section 2.3), restore purchases
  (currently only on the subscription screen), export my data.
- Add **Notifications** group: per-type opt-out for reminders and
  automations, quiet hours. Today permission prompts exist but no
  preferences screen.
- Add **Personalization** entry that links to the existing memory privacy
  toggles inside Knowledge Hub.
- The language picker omits European Portuguese (`pt`) even though the locale
  is supported (from static reading of `settings_screen.dart:474-493`).

### 4.4 Localization

Roughly 93 hardcoded English strings remain across screens, widgets, and
features (from static reading; approximately 87 percent of call sites are
localized). Worst areas:

- The entire `lib/features/actions/` tree, including "Automations", "Run
  now", "Create another in Chat".
- AI Personality form labels ("Personality", "Humor Level", and the rest),
  while the dropdown values are localized.
- Drawer: "Archived (N)", "Rename conversation", "Delete conversation?",
  and the date group headers "Today", "Previous 7 days", "Previous 30 days",
  "Older".
- Image quick-action chips (Translate, Analyze, Describe, Extract Text,
  Explain, Identify) and their prompt bodies.
- Loading messages in `lib/services/loading_message_service.dart`.
- Some non-English `.arb` files contain untranslated English values, for
  example `app_ru.arb` around line 586. `lib/l10n/TRANSLATION_STATUS.md`
  tracks this backlog.

Also update stale Deep Research upgrade copy that names "gpt-5.2 advanced
reasoning" in 16 locales while the default route is now GPT-5.6.

### 4.5 Accessibility

- `Semantics(` appears about 28 times across 10 files; `semanticLabel:`,
  `MergeSemantics`, and `excludeSemantics` appear zero times (from static
  reading). Around 104 raw gesture detectors versus 31 tooltips. Start with
  the chat message action row, composer controls, and drawer rows.
- Minimum button height is 44 points in `howai_theme.dart:278, 288`. Material
  guidance is 48 dp; iOS guidance is 44 pt. Consider 48 on Android.
- Respect system text size (P5).
- Arabic is a supported locale; run an RTL pass on the composer, drawer, and
  place cards, and check `EdgeInsets` versus `EdgeInsetsDirectional` usage.

### 4.6 Theme consistency

- Hardcoded hex colors (`0xFF0078D4`, `0xFF8E6CFF`, `Colors.grey.shade100`)
  sit alongside `context.howaiColors` in the chat widgets; several are
  light-mode only.
- Deprecated `withOpacity` is used widely in `chat_input_widget.dart` and
  `chat_message_widget.dart` while newer files use `withValues(alpha:)`.
- No accent color choice exists. Optional; the single blue is a deliberate
  part of the M4.1 system. If you add one, make it a small palette, not a
  color wheel.

### 4.7 Places and Maps

`lib/widgets/place_result_widget.dart` is about 7,700 lines and 13 classes.
`docs/M4_6_PLACES_MAPS_REFACTOR.md` already defines the target components and
five slices; slice 1 (characterization) is done. Resume slices 2 through 5
rather than re-planning. Two facts to add to that plan:

- The file makes direct client-side calls to `maps.googleapis.com` with an
  embedded key (from static reading at `:2185`, `:4113`, `:6635`), while
  OpenAI and ElevenLabs are proxied. The Maps key is restricted differently
  from a provider secret, but the inconsistency is worth a deliberate decision.
- Three different config names are used for that key in one file
  (`googleApiKey`, `googleMapsApiKey`, `googlePlacesApiKey`).

Itinerary building was named as a 2.x follow-up in the 2.0 plan. It should
wait until the refactor lands.

---

## 5. Cleanup that unblocks the above

Dead or unreachable code found by search (verified unless noted). Removing it
first makes the feature work above safer and smaller.

| Item | Size | Notes |
| --- | --- | --- |
| `lib/screens/street_view_screen.dart` | 452 lines | Zero references; duplicate of `street_view_modal.dart`. |
| `ResearchWorkspaceScreen` | 30 lines | Never routed or instantiated; copy says "COMING IN THIS RELEASE". Delete or route it behind a real feature. |
| `lib/core/config/feature_flags.dart` | small | No production consumers; only its test. Server flags are real and read in the proxy. Either wire a client fetch or delete. |
| `_shareMessage`, `_buildVoiceInputButton` in `ai_chat_screen.dart` | ~385 lines | Never called. Reuse `_shareMessage` for C4 or delete. |
| `feature_comparison_table`, `usage_display_widget`, `subscription_banner` (its only reference is a dead import at `ai_chat_screen.dart:22`), `subscription_guard`, `sync_status_indicator`, `migration_dialog` | 6 widgets | Zero live references; hardcoded English; several light-mode only. `feature_comparison_table` also states wrong limits (10 and 3 per week versus the real 15 and 5). Keep `sync_status_indicator` if you do 4.2. |
| Showcase tour plumbing | scattered | Replace per G1. |
| `_shareVisionFrame(requestResponse: true)` | small | Reuse for V2 rather than delete. |
| Naming debt | none | `ElevenLabsCallScreen` is the provider-neutral call screen whose primary provider is OpenAI; `MainTabScaffold` has no tabs. Rename during the next touch. |

Structural debt worth one slice per release, behind characterization tests:

- `ai_chat_screen.dart` is about 7,400 lines in one `State`. The 2.0 plan
  called for extracting the chat shell, composer controller, message actions,
  and approvals. C1 through C4 all touch this file, which is a natural moment
  to extract the message list and streaming controller.
- Messages are deduplicated and sorted on every `build`
  (`ai_chat_screen.dart:2711-2772`). Move that to the provider or to load
  time.
- `ChatMessage.timestamp` is a `String` re-parsed on every sort. Store a
  `DateTime`.
- Test gaps: no tests for `ConversationProvider`, `ProfileProvider`,
  `AIPersonalityProvider`, `KnowledgeHubService`, `KnowledgeSourceService`,
  `PersonalMemoryService`, `SyncService` end to end, or `ai_chat_screen`.
  The current suite is 57 Flutter files plus 28 Edge Function tests and is
  strong on policies and models.

---

## 6. Proposed release shape

The previous single 2.1 table mixed about four to six weeks of P0 work with
four more M-sized features; as written it was roughly double a realistic
part-time window. It is now split three ways: an immediate hotfix, a locked
2.1 must-have list, and a stretch list that cannot silently displace the
must-haves.

### 6.1 HowAI 2.0.7 — hotfix (ship now, independent of feature scoping)

Two verified data bugs are destroying local history on user devices today.
They do not wait for a feature train.

| Priority | Item | Section | Size |
| --- | --- | --- | --- |
| P0 | Single-row message delete + regression test | 2.1 step 1 | S |
| P0 | Message-delete sync semantics (tombstone or local-only) | 2.1 step 2 | S |
| P0 | Fix pagination past 100 messages | 2.2 | S |
| P0 | Store-driven trial badge | 2.4 | S |

The 2.4 badge fix rides along only if Open question 4 (live store offer
configuration) is answered before the cut; otherwise it defers to Phase 1.

### 6.2 HowAI 2.1 — "Finish the job"

Target: four to six weeks part-time, counting only the must-have table.

Must-have (locked scope):

| Priority | Item | Section | Size |
| --- | --- | --- | --- |
| P0 | In-app account deletion (Edge Function + Settings UI) | 2.3 | M — start week 1; only P0 with store-rejection teeth and only one needing server work |
| P0 | Section 2.5 trust items | 2.5 | S |
| P1 | Full reminder and automation tools, chat and voice | A1 | S–M |
| P1 | Extract message list and streaming from `ai_chat_screen.dart` | 5 | M — C1 through C4 all pay this tax; pay it once, up front |
| P1 | Stop, regenerate, edit-and-resend, retry | C1 | M |
| P1 | Code-block copy and scroll | C3 | S |
| P1 | Tap to share camera frame | V2 | S |

Stretch (enters only if must-have finishes with slack; each is independently
shippable):

| Priority | Item | Section | Size |
| --- | --- | --- | --- |
| P2 | Web-search sources panel | C2 | M |
| P2 | Share and export conversation | C4 | S–M |
| P2 | Snooze picker and natural snooze | A2 | S |
| P2 | Reconcile the two voice quota systems | V5 | S — listed under ideas but previously absent from any release table; decide before more voice features, which V1 is |
| P2 | Dead-code removal | 5 | S |
| P2 | Composer density, inline errors, thinking-level persistence | 4.1 | S–M |
| P2 | Localization sweep of Actions, Personality, drawer | 4.4 | S–M |

Pulled out of 2.1:

- **K1 (document retrieval) → 2.1.x.** Larger than M: signed-in users get
  server-owned memory injection (`howai-memory-context.ts`), so a
  client-only wire-up half-ships the feature for the paying majority.
  Needs the server-side counterpart in scope first.
- **V1 (continue this chat by voice) → 2.2.** The most differentiating item
  on the list, but it is a server instruction change plus transcript
  routing; it should not cannibalize A1, which is the smaller bet with the
  larger certainty.

Store note draft (must-have scope): "HowAI can now pause, snooze, and finish
your reminders by voice or text. Stop or redo any answer, copy code with one
tap, and share what your camera sees during a call. Delete your account from
inside Settings. Plus fixes for message deletion and long conversation
history." If C2 and C4 land as stretch, append: "See the sources behind web
answers and share whole conversations."

### 6.3 HowAI 2.2 — "Meet the OS"

Share into HowAI (P1), Siri and Android shortcuts (P2), widgets (P3), iPad
two-pane (P4), system text size (P5), quick actions (P6), plus V1 (continue
this chat by voice), K1 with its server counterpart, the Places refactor
slices 2 through 5, and one or two new automation templates (A3).

### What I recommend not doing yet

- Do not build the persistent Research workspace. The 2.0 plan deferred it;
  the stub should be removed, and Deep Research should stay a chat mode until
  there is evidence users want saved reports.
- Do not restore the persistent tab bar. The M4.1 decision holds.
- Do not add third-party connectors (calendar sync, email, Slack) before A1
  proves the approval system on a wider set of low-risk actions. The `.ics`
  export in A4 is the safe first step.
- Do not enable Market briefings until a structured market-data source exists,
  as the plan already states.
- Do not add an accent-color picker or new decorative UI. The M4.1 semantic
  system is a strength; spend the polish budget on accessibility and
  localization instead.

---

## 7. Execution phases and commit points

Work in small batches. Each phase below ends at a **green commit point**:
`flutter analyze` clean and `flutter test` green; for server commits, the
Edge Function suite under `supabase/functions` runs green too. Rules for
every commit: one logical change, its tests land in the same commit, no
commit mixes two phases, and any commit can be reverted alone without
leaving a half-wired feature. Commit messages carry the phase number
(`[P0]`, `[P1]`, …) so history stays readable while work overlaps.

### Phase 0 — Hotfix 2.0.7 (ship within days, off the feature branch)

| Commit | Content |
| --- | --- |
| `0.1` | `deleteChatMessageById` in `database_service.dart`; `_deleteMessage` calls it instead of `deleteChatMessagesBefore`; regression test proves earlier messages and other conversations survive. (Section 2.1 step 1) |
| `0.2` | Message-delete sync semantics: pick tombstone-and-enqueue versus local-only, implement the chosen path in one owner (`MessageService`/outbox), test both the delete and the pull-back. (Section 2.1 step 2) |
| `0.3` | Pagination: align `_hasMore` with the limit actually fetched (or fetch `_pageSize` and offset correctly); test with a >100-message fixture. (Section 2.2) |
| `0.4` | Store-driven trial badge, gated on Open question 4 being answered first. (Section 2.4) |
| `0.5` | Version `2.0.7+54`, `CHANGELOG.md`, hotfix release note. |

### Phase 1 — 2.1 P0s: compliance and trust (week 1; server work starts first)

| Commit | Content |
| --- | --- |
| `1.1` | `delete-account` Edge Function: cascade conversations, messages, attachments, memories, reminders, automations, push devices, entitlement rows, then the auth user. SQL migration + Edge Function tests. (2.3) |
| `1.2` | Settings → Account → Delete account: confirmation sheet stating store entitlements are not cancelled, call 1.1, localize keys for all locales. (2.3) |
| `1.3` | Account group in Settings also gains Restore purchases (moved from the subscription screen) and Export my data entry point. (4.3) |
| `1.4` | Trust items, one commit each cluster: thinking-level Pro-lock feedback + persistence; remove `Haoziiiiiii` from the shipped voice list; replace the three `HaoGPT` user-visible strings. (2.5) |
| `1.5` | Audit `_filterTechnicalContent` against real replies; narrow the pattern list or delete the filter. (2.5) |

### Phase 2 — Agent surface completes (A1, then A2)

| Commit | Content |
| --- | --- |
| `2.1` | Chat strict tool definitions for `reminders_snooze/complete/pause/skip_next/delete` and `automations_update/pause/resume/run_now/delete`, plus the chat prompt-policy text that describes them. Server handlers already exist; zero new execution paths. (A1) |
| `2.2` | Approval-card labels and voice-approval copy for every new action. (A1) |
| `2.3` | Voice parity: extend `realtime-reminder-tools.ts` and add automation tools to the `realtime-session` tool list. (A1) |
| `2.4` | End-to-end tests: every new action through propose → approve → execute, chat and voice. (A1) |
| `2.5` | Snooze picker on the approval card replacing the hardcoded 10 minutes; natural "snooze until tomorrow 9" flows through the new tool. (A2) |

### Phase 3 — Chat table-stakes (extraction first, then C1, C3 anytime)

| Commit | Content |
| --- | --- |
| `3.0` | Characterization tests pinning observable behavior of the message list and streaming path **before** any move. (Section 5 debt) |
| `3.1` | Extract message list + streaming controller out of `ai_chat_screen.dart` into `lib/features/chat/`. Pure move, no behavior change, still green. |
| `3.2` | Stop: cancel the stream, keep and persist the partial text. (C1) |
| `3.3` | Regenerate on the last assistant message. (C1) |
| `3.4` | Edit-and-resend on user messages: truncate the tail, resend. (C1) |
| `3.5` | Inline error row with Retry replacing the snackbar; stop silently removing the placeholder row. (C1, 4.1) |
| `3.6` | Code blocks: copy button, language label, horizontal scroll. (C3 — independent of 3.0–3.5; may land in any phase after Phase 0) |

### Phase 4 — Stretch (only with slack; each item independently shippable)

In value order: C2 sources panel (proxy telemetry → "Searched the web" chip
→ collapsible sources list; two commits); C4 share/export (revive
`_shareMessage`, wire `onShare`, remove the dead `onShare: null`; two
commits); A2 if not in Phase 2; V5 (write the decision, delete the losing
quota system); dead-code removal, one commit per file cluster in Section 5;
localization sweep, one commit each for the Actions tree, the Personality
form, and the drawer.

### Phase 5 — Next train (2.1.x / 2.2)

K1 (server counterpart in `howai-memory-context.ts`, then client wiring,
then chunk-source chips); V1 (bounded chat history into voice instructions,
transcript into the same conversation); then Section 6.3. V5 must already be
done — V1 adds load on the quota system it reconciles.

### 7.1 Landing status — execution of Phases 0–4 (baseline `31901e1`, 2026-09)

Phases 0–3 landed fully green across 20 commits (0.3 spans two); Phase 4
landed partially across 8. A known cosmetic deviation: the Phase-4 C4/D
commits were tagged `[P3]` at commit time because they continued the
Phase-3 session; the bracketed item numbers (`4.C4a`, `4.D1`, …) remain
authoritative for phase identity.
Every commit carries a `[Pn][n.n]` tag and a scope body. QA gates at each
commit: `flutter analyze` (warnings baseline only, 0 errors, now 465),
`flutter test` (321 green at the final commit; every commit message
records its own counts, and the counts differ slightly between commits
because some recorded full-suite totals and some recorded touched-file
totals), `node
scripts/check-localizations.mjs` (now 1050 x 17 locales), and the Deno Edge
suite (177 tests) at every server touch.

**Shipped.** 0.1–0.5 (single-row delete, tombstone sync policy, pagination,
store-badge code path, 2.0.7+54 version bump and CHANGELOG); 1.1–1.5
(brand sweep, export/restore rows, account-delete Edge Function + Settings
UI, release-metadata test, cleanup); 2.1–2.5 (per-kind update tools,
approval labels, automation tools, snooze picker, voice delete enums);
3.2 (user-stop keeps partial answer, stop button); 3.6 (code-block cards
with copy button); l10n `editMessage` key; 3.3–3.5 in one combined commit
(regenerate/edit-and-resend/inline error banner; entangled helpers — stated
in the commit body); 4.C4a (per-message PDF share revived, dead
`onShare: null` removed); 4.C4b (drawer conversation text/Markdown share);
4.D1–D4 (dead-code clusters: street-view duplicate, research stub, six
widgets + `BrandedAppTitle` extraction, client FeatureFlags shell, dead
`_buildVoiceInputButton`); 4.L1 (Actions-workspace l10n, 34 keys) and 4.L2
(drawer l10n, 17 keys, `pt` added to the language picker).

**Deviations.** 1.3 restore button stays on the subscription screen; 2.5
snooze lives in the workspace menu, not the approval card; 3.3–3.5 share a
commit. 3.0/3.1 (message-list/streaming extraction behind characterization
tests) were **deferred**: the extraction is a pure-move refactor of a
7,400-line `State` with no chat-screen harness, not verifiable end-to-end
in this environment; features were built directly in the screen instead,
which repays nothing but also banks no risk. The Phase-4 rule "only with
slack" was applied to the rest.

**Deferred with decisions.** C2 (sources panel): needs proxy
`web_search_calls` telemetry plumbed through the streaming contract plus
live Pro-account verification; left untouched rather than half-wired.
V5 (voice quotas): **decision — the server-side policy
(`supabase/functions/_shared/realtime-voice-policy.ts`, enforced in
`realtime-session`) is authoritative** because it is the only tamper-proof
enforcement and it already gates the realtime feature; the client SQLite
minute budgets (`voice_call_usage_service.dart`, consumed only by
`elevenlabs_call_screen.dart`) are the losing system. **Deletion is
deferred**: the ElevenLabs/OpenAI call screen has no server-side per-minute
accounting today, so deleting its only gate would open a free-tier hole in
a live product path. Migration: move that screen behind a session mint in
the style of `realtime-session` (server counts minutes), then delete
`voice_call_usage_service.dart` and its call-screen wiring in one commit.
Personality-form l10n sweep: deferred — its trait labels
(`Caring & Compassionate`, humor/length enums) double as stored/AI-facing
values; a display-vs-stored split must land before a flat-key sweep makes
the strings safe to translate.

**UNVERIFIED register (carried honestly).** The RLS migration
`20260907000000_message_delete_rls_policy.sql` and the `delete-account`
Edge Function are committed but not deployed; live store intro-offer
configuration was never queried (open question 4 stands); real-device
behaviors (stop button, snooze sheet, code-block visuals, inline error
banner, share sheets) are widget-test- and code-path-verified only; Android
merged-manifest steps not executed; all new translations machine-quality
(`lib/l10n/TRANSLATION_STATUS.md`); voice/realtime flows statically verified
(Deno suite green ≠ deployed); C1 screen-internal chains (retry/edit/
regenerate against the live stream) have no automated coverage — the
deferred 3.0/3.1 extraction debt again.

## 8. Open questions to settle before scoping



1. Message-delete sync policy for commit `0.2`: tombstone-and-enqueue, or
   explicit local-only? The bug fix needs an answer within days; the rest of
   this list can wait for scoping.
2. Which server-side flags are currently on for general users: free web
   search, reminders, generated automations, Realtime voice? The client
   `FeatureFlags` class does not tell us, and I did not query the live
   `app_feature_flags` table.
3. What are the deployed model IDs behind `howai-chat` and `howai-chat-mini`?
   The checked-in defaults are `gpt-5.6-sol` and `gpt-5-nano`; live secrets
   may differ.
4. Is the introductory offer configured identically for monthly and yearly on
   both stores, and is it limited to new subscribers?
5. Which is authoritative for voice minutes, the client SQLite budget or the
   server session policy?
6. Is there appetite for native code work (share extension, App Intents,
   widgets) in 2.2, or should 2.2 stay Dart-only?

---

## Appendix: source of each claim

- Added or corrected during the review pass: message deletes enqueue no
  outbox tombstone (outbox `delete` exists only for `conversation`,
  `database_service.dart:1800-1824`); server action counts confirmed at 8
  reminder and 5 automation; voice tool list has no automation tools;
  `_selectionMode` never set true; `_shareVisionFrame` only ever called with
  `requestResponse: false`; `subscription_banner`'s only reference is a dead
  import; the showcase symbol is `shouldShowShowcase`, not `startShowCase`.
- Verified by reading exact lines: 2.1, 2.2, 2.3, 2.4, thinking-level
  discard and non-persistence, test voice, HaoGPT strings, tool exposure list
  in A1, dead retrieval function in K1, personality fields not injected in K3,
  zero `textScaler` references, dead showcase gate (`shouldShowShowcase`
  pinned to 1.3.4), no share or
  widget or intents integration, voice session instructions in V1, dead
  files in Section 5.
- From static search, not independently re-read: `_filterTechnicalContent`
  behavior, hardcoded-string counts, semantics counts, breakpoint counts,
  Maps direct-call line numbers, `pt` missing from the language picker,
  untranslated `.arb` values.
- Not checked: live Supabase configuration, deployed models, store offers,
  device behavior, package availability or maintenance on pub.dev, current
  App Store guideline wording.
