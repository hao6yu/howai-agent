-- Enable user-initiated message deletion (2.0.7 hotfix, plan commit 0.2).
--
-- Before this policy, signed-in users could delete messages locally while
-- the server copy stayed live and invisible to the client: RLS silently
-- filtered client DELETEs to zero rows, and the next pull re-downloaded the
-- "deleted" message (the resurrection bug that made local-only deletion
-- untenable). The client tombstones deletions and replays this hard delete
-- until a read-back confirms the row is gone.
--
-- Ownership is proven through the owning conversation, mirroring the
-- existing insert/view policies exactly. Messages have no user_id column;
-- conversation cascades already handle conversation-level removal, so this
-- policy adds nothing beyond per-message deletes by the conversation owner.
--
-- Hard delete (not tombstoning) is deliberate: message content is immutable
-- after creation except for image_urls backfill, the client keeps its own
-- tombstone ledger until absence is confirmed, and account-level deletion
-- (the compliance purge) clears everything regardless.

create policy "Users can delete own messages"
  on public.messages
  for delete
  to authenticated
  using (
    exists (
      select 1
      from public.conversations
      where conversations.id = messages.conversation_id
        and conversations.user_id = (select auth.uid())
    )
  );
