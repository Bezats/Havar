HAVAR WEBSITE + ADMIN DASHBOARD (DEPLOY-READY STARTER)

Included:
- Existing HAVAR website and logo artwork.
- The bouquet photos already supplied in the conversation.
- admin.html: secure email magic-link login and dashboard.
- Product management: add/edit/delete products, English + Amharic names/descriptions, category, price, sort order and image uploads.
- Website settings: hero text, Telegram links, phone, primary brand color and product image display height.
- supabase-setup.sql: database tables, row-level security, and public image storage bucket.
- supabase-config.js: project URL and public anon key configuration.

IMPORTANT: This is not yet a live website. I cannot create a Supabase project, receive its private setup credentials, verify your email inbox, or publish under an account on your behalf from this chat. Your email has been configured as the ONLY admin email in the SQL and frontend allowlist:
bezatsehaye090@gmail.com

SETUP (one-time):
1. Create/sign in to your own Supabase account at https://supabase.com using the admin email above.
2. Create a new project named HAVAR. Keep it separate from any Dukan project.
3. In Supabase > SQL Editor, open supabase-setup.sql, paste the full contents and Run.
4. In Supabase > Project Settings > API, copy the Project URL and anon/public key.
5. Paste both into supabase-config.js. NEVER paste a service_role key into website files or share it in chat.
6. In Supabase > Authentication > URL Configuration, add your final website URL to Site URL and Redirect URLs. For local preview, add http://localhost:8000/** temporarily.
7. Deploy the entire havar_website folder to a static host such as Netlify or Cloudflare Pages. The folder contains index.html and admin.html at its root.
8. Open your published URL + /admin.html. Enter bezatsehaye090@gmail.com and request a magic link. Open the email on the same device/browser to sign in.
9. Test adding a product and uploading an image. It should appear in the public product gallery after refresh.

ADMIN HANDOVER:
- At present, only bezatsehaye090@gmail.com is authorized by the database policies.
- Before passing admin control to Havar's owner, change the email in supabase-setup.sql policies and supabase-config.js, then run the updated policies in SQL Editor and verify the new admin login. Do not simply give away your own email access.
- Keep the Supabase project owner account secure and enable MFA if available.

LIMITATIONS:
- The admin can manage the product catalogue and selected homepage/contact settings. The current static sections (e.g. some story/wedding copy and all layout structure) are still in the HTML and are not yet editable from the dashboard.
- Existing Telegram links are used; no phone number or product prices have been invented.
- Telegram channel media was not scraped; gallery uses images already supplied in this chat.
