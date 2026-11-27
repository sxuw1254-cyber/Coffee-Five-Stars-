Cafe 5 Star website release

Included:
- index.html: customer gallery, photo upload, shareable image links, voting UI.
- admin.html: authenticated admin login, moderation (approve/reject/delete), votes sorting.
- admin_setup.sql: policies needed for admin operations on your existing Supabase schema.

Upload:
1. In your new GitHub repository, upload/replace index.html and admin.html at repository root.
2. Upload cafe-logo.jpg at root (the logo file you already have).
3. GitHub Pages Settings -> Pages -> Branch main / root.
4. Run admin_setup.sql in Supabase SQL Editor.

Admin account:
1. Supabase -> Authentication -> Users -> Add user; create your own admin email/password.
2. Copy that Auth user's UUID.
3. In SQL Editor, run: insert into public.admin_users(user_id) values ('YOUR-UUID');
4. Admin page is: https://YOUR-GITHUB-USERNAME.github.io/YOUR-REPO/admin.html

Important:
- Admin telephone number is NOT an authentication password and is not embedded in the website.
- Customer phone numbers are not requested or displayed by this version.
- Public photo upload is pending review; admin must approve.
- This current browser-key voting is a best-effort duplicate guard per browser/device. It cannot guarantee one vote per human across multiple devices or cleared browser data. For strong voting integrity, add OTP/identity verification or a server-side anti-abuse service before announcing a verified one-person-one-vote contest.
- Supabase publishable key is intended for public frontend use. Never add a secret/service_role key to website files.
