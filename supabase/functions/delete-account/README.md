# delete-account

JWT-protected, service-role account deletion for App Store 5.1.1(v).

- `POST` with `{ "confirm": true }`; requires a signed-in user (anonymous
  accounts may also be deleted).
- Deletes the auth user, which cascades every owned relational row (verified
  against every migration: each table's foreign key reaches `auth.users`
  with `ON DELETE CASCADE`, directly or transitively).
- Sweeps `chat-attachments` storage objects under the account's own `<uuid>/`
  prefix first; the auth user is only deleted once the sweep is clean, so a
  failure leaves the account intact and the request retriable.
- Never deletes storage objects outside the caller's own prefix.
- Store subscriptions are NOT cancelled; clients must state this in the
  confirmation copy.
- Deploy: `supabase functions deploy delete-account` (UNVERIFIED: deployment
  is out of scope for code review).
