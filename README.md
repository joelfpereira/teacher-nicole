# Teacher Nicole v1.5.2

Stable multi-student, attendance, per-student billing and calendar-invitation release. Promoted from the validated v1.5.2.1 duplicate-submit baseline after Microsoft invitation create/update/no-op QA passed. Student profiles support calendar email and invite preference; individual/group lessons support optional attendee invitations; duplicate lesson creation is guarded by immediate UI locking plus creation_key idempotency. The hardened outlook-update-event is deployed separately in Supabase and PATCHes only changed Microsoft Graph event properties.
