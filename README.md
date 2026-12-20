# Teacher Nicole V1.5.3 - Google Meet links

This is the simplified release built on V1.5.2.4. No Google OAuth or automatic Meet creation.

- Nicole can save an optional regular Google Meet URL on a student's profile.
- When creating or editing a lesson, she can paste a new Google Meet URL or select the student's saved URL for an individual lesson.
- Group lessons require explicit entry of a shared link.
- Nicole sees Start lesson and assigned students see Join lesson, except on cancelled lessons.
- Existing scheduling, billing, student access, calendar and Outlook integration code remains unchanged except the lesson form now stores the meeting fields.

## Prerequisite
The Supabase `profiles` table must already have `default_meeting_provider` and `default_meeting_url`, and `lessons` must have `meeting_provider` and `meeting_url`. These were added in the V1.5.3 migration previously completed. Existing RLS must allow Nicole to update profiles and lessons, and students to read only their assigned lessons.

## Outlook limitation
The deployed Outlook create function may include a link for new one-off events. The old Outlook update function is intentionally unchanged. If Nicole changes/removes a link on an existing Outlook-linked lesson, the Outlook invitation body may retain the old link. Use Teacher Nicole's Join button as the authoritative link for edits. Do not deploy the saved draft update function.

## Deployment
Upload the contents of this ZIP to the existing GitHub project root, retaining the `src` and `public` folders. Keep Vercel environment variables unchanged. Version 1.5.2.4 is the rollback baseline.

## Quick smoke test
1. Open a student profile and save a valid https://meet.google.com/ URL.
2. Create a lesson for that student, click Use student's regular link, and save.
3. Open lesson details as Nicole and as that student: Start / Join lesson should appear.
4. Edit a different lesson with a new link, and confirm it does not overwrite the student's regular link.
5. Create a group lesson with a shared link. Confirm only assigned students can see it.
6. Check a cancelled lesson does not offer Join, and billing/attendance remain functional.
