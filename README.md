# Teacher Nicole v1.5.2.1

Duplicate lesson-creation protection on the validated v1.5.2 invitation-intent baseline. New/Edit Lesson now acquires an immediate saving lock; the submit button changes to Creating… or Saving… and is disabled until completion. One-off creation carries one client-generated UUID creation_key for the whole submit attempt, backed by the unique Supabase index. Recurring-series submission is UI-locked and assigns a unique key to each legitimate occurrence. Existing group participants, per-student attendance/billing, invitation intent and Outlook lifecycle are preserved.
