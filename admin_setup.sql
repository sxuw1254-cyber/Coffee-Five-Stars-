-- Cafe 5 Star: secure admin policies, compatible with existing tables
-- Run once in Supabase SQL Editor. Does not delete tables or submissions.

-- Allow admin account to see its own membership record.
drop policy if exists "Admin can read own membership" on public.admin_users;
create policy "Admin can read own membership"
on public.admin_users for select to authenticated
using (user_id = auth.uid());

-- Only approved images are public; pending/rejected are admin-only.
drop policy if exists "Admins can view all submissions" on public.submissions;
create policy "Admins can view all submissions"
on public.submissions for select to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins can update submissions" on public.submissions;
create policy "Admins can update submissions"
on public.submissions for update to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins can delete submissions" on public.submissions;
create policy "Admins can delete submissions"
on public.submissions for delete to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

-- Admin can privately read participant contact data (if any is collected).
drop policy if exists "Admins can read private contacts" on public.submission_private;
create policy "Admins can read private contacts"
on public.submission_private for select to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

-- Admin can remove stored images.
drop policy if exists "Admins can delete cafe photos" on storage.objects;
create policy "Admins can delete cafe photos"
on storage.objects for delete to authenticated
using (bucket_id = 'cafe-photos' and exists
  (select 1 from public.admin_users a where a.user_id = auth.uid()));

-- Public should not be able to read private contacts or admin membership.
-- RLS enabled and no anon SELECT policies means these are private.

-- ADMIN SETUP (do this after creating an admin user in Supabase Auth):
-- 1) Supabase Dashboard -> Authentication -> Users -> Add user.
-- 2) Create an admin email/password you control.
-- 3) Copy that user's UUID from Auth Users.
-- 4) Replace UUID below and run this one statement separately:
-- insert into public.admin_users(user_id) values ('PASTE-AUTH-USER-UUID-HERE');
