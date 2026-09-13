# Changelog

## 2.0.7+54 — 2026-09-08

### Fixed

- Deleting a single chat message now removes exactly that message. It
  previously deleted the message **and every older message in the entire
  profile**, across all conversations (data-loss bug; the removed history
  could not be recovered by the app).
- Message deletion now has coherent sync semantics: deletions are
  journaled locally (database schema v23 tombstone ledger), are never
  resurrected by sync downloads, and are replayed to the server until it
  confirms the row is gone. Deploy
  `supabase/migrations/20260907000000_message_delete_rls_policy.sql`
  before shipping builds with this change, or remote deletes stay pending
  (locally deleted messages do not come back either way).
- Long conversation histories paginate again. Conversations of 100+
  messages previously hid everything older than the first 100 behind a
  page-size mismatch that reported "no more history" on first open.
- Subscription screens no longer assert "First month free" / "Start free
  month today" unconditionally: the claims render only when the store's
  own product data reports a qualifying free-month introductory offer.
- Account deletion (Settings → Delete account) now actually removes chat
  attachments from storage. The delete-account Edge Function previously
  listed only the top level of the account's storage folder and compared
  folder-relative names against full-path prefixes, so the sweep always
  selected zero objects and reported success while every attachment
  survived deletion; the sweep now walks the account prefix recursively
  and rebuilds bucket-root paths before removal.
- Conversation share/export renders the transcript in chronological order
  (it previously came out newest-to-oldest due to a stray reversal of an
  already-chronological fetch).

## 2.0.5+50 — 2026-08-25

### Fixed

- Prevented early taps or vertical scrolling from freezing the conversation
  drawer while its opening spring is still moving.
- Prevented streaming responses from pulling readers back to the latest message
  after they intentionally scroll upward.
- Removed an incorrect reverse-list offset correction that could make older
  message pagination jump.

### Improved

- Made long conversation histories render lazily, including archived rows, for
  smoother drawer opening and scrolling.
- Debounced local message-content search and reduced redundant conversation
  provider rebuilds.
- Isolated live response updates to the chat list, added smooth bottom
  following and a latest-message control, and polished loading, selection, and
  typing transitions with reduced-motion support.
- Added regression coverage for mid-animation drawer interaction and
  thousand-conversation drawer histories.

## 2.0.3+48 — 2026-08-08

### Fixed

- Prevented photo-first conversations from returning to the new-chat screen
  during background synchronization.
- Prevented stale remote snapshots from deleting conversations uploaded while
  synchronization is in flight.
- Kept streamed chat requests active until completion and routed photo analysis
  through the complete-response path.

### Improved

- Reduced memory pressure from full-resolution pending-photo thumbnails.
- Added localized provisional titles for photo-only conversations.
- Made Edge Function release checks deterministic and Android release signing
  fail closed.
- Added focused regression coverage and a `2.0.3` release runbook.
