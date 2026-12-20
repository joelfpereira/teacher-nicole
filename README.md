# Teacher Nicole V1.5.3.1 - Material management

Changes ONLY material management, based on V1.5.3.

## Required before deploying
Run `supabase/20261220_material_management.sql` in Supabase SQL Editor, after reviewing the schema assumptions below. This is a database migration and adds two admin-only RPC functions. No Outlook or Google Meet changes.

Schema assumptions (inspect in Supabase before running): `public.materials.id` is bigint, `public.materials.student_id` is uuid, `public.lesson_materials.material_id` references materials.id, `public.profiles.id` is uuid and role='admin' identifies Nicole. The `student-materials` Storage bucket is private.

## Features
- Student profile: **Remove from student** unassigns a material, clears its lesson links, and keeps its file/record in the admin Materials library.
- Admin Materials library: filter **Unassigned materials** and **Delete permanently**, with confirmation. Database removal and lesson unlinking occur in one transaction via an admin-checked RPC. The frontend then requests Storage deletion for uploaded files.
- External links delete their database record, not the remote website.

## Storage caveat
Supabase Storage deletion uses Nicole's authenticated client and requires a matching Storage DELETE policy. If Storage removal fails, the UI reports the orphaned file. A storage failure does not restore the deleted material record. Verify the existing bucket policy before performing a permanent deletion. Test with disposable files first.

## Testing
1. Run migration and confirm successful SQL execution.
2. Create disposable file and external link for Test Student.
3. Remove each from student, verify they disappear from student profile and lesson links but appear under Materials > Unassigned materials.
4. Delete a disposable external link from Materials and verify it disappears.
5. Delete a disposable uploaded file and verify it is absent in Supabase Storage bucket `student-materials`.
6. Confirm students cannot call either RPC, and attendance, billing, calendar, Outlook and Google Meet still work.

Rollback frontend: V1.5.3. Database migration is additive except for making student_id nullable and should be reviewed separately if rollback is needed.
