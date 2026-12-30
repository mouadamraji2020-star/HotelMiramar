# Hôtel Miramar Tanger — Website handover

## What this is
The official website for Hôtel Miramar, a 3-star seafront hotel at 168 Avenue Mohamed VI, Tangier, Morocco (40 rooms).
It's a static site (plain HTML/CSS/JavaScript, no framework, no build step), hosted on GitHub Pages.
The owner is a beginner programmer who works at the hotel's reception.

## Files
- `index.html`: the whole website (HTML + CSS in `<style>` + JavaScript in `<script>`).
- `images/`: the hotel's own photos, already resized and compressed.
  - `hero.jpg`: daytime photo of the facade on the Corniche (top banner)
  - `facade.jpg`: close-up of the facade with the MIRAMAR sign ("Welcome" section)
  - `room-double-sea.jpg`, `room-twin-sea.jpg`, `room-twin-city.jpg`, `room-triple-sea.jpg`, `room-triple-city.jpg`: one photo per room card
  - `gallery-1.jpg` … `gallery-8.jpg`: photo gallery (gallery-2 is the romantic room set-up with towel swans)

## Design (current = "professional modern" version)
- Font: Manrope (Noto Kufi Arabic for Arabic). Colours: white / light grey `#f6f7f8`, near-black `#0c1116`, accent ocean blue `#0e7490`.
- The CSS has layers: the original base styles first, then a "VERSION 3 — Modern" block, then a "V4 — refined professional" block. Later blocks override earlier ones. When editing styles, edit or override in the V4 block.
- Sections in order: header + language switch, hero, booking bar, highlights strip, About, Rooms (5 cards), Services (8 tiles), Gallery (8 photos + full-screen lightbox), Location (Google Maps embed), Good to know, Contact + WhatsApp form, footer (4 columns), floating WhatsApp button.

## Languages
English, French, Spanish and Arabic (Arabic switches the page to right-to-left). Spanish (`T.es`) was added Nov 2026; browsers set to Spanish open the site in Spanish automatically. The admin page has a Spanish banner message box (setting `banner_es`); the admin interface itself stays EN/FR/AR. All text lives in the `T` object in the script (`T.en`, `T.fr`, `T.ar`). Elements use `data-i18n="key"` (text) or `data-i18n-ph="key"` (placeholder). **Any new text must be added in all 4 languages (EN, FR, ES, AR).**

## Reservations
- No Booking.com. Every "Book now" / "Check availability" button opens a 2-step reservation pop-up: (1) dates, guests, room choice (rooms that sleep fewer than the guest count are greyed out) → (2) name, phone/WhatsApp, email, arrival time, message.
- On submit, it POSTs JSON to FormSubmit: `https://formsubmit.co/ajax/hotelmiramartanger@gmail.com`. The hotel receives an email with a table of the details; Reply goes to the guest.
- FormSubmit needs a one-time activation: after the first real submission from the live site, click "Activate" in the email FormSubmit sends to hotelmiramartanger@gmail.com (check Spam).
- If sending fails, the guest gets a `mailto:` fallback link.
- The site says the reception replies by email to confirm availability and explain the deposit; the reservation is confirmed once the deposit is received. No payment is taken on the site. The email sent to the hotel is labelled "Reservation request (not confirmed until the deposit is received)".
- The hotel has no terrace (removed from the site).

## Settings to edit (top of the `<script>`, `CONFIG` object)
- `phone`: +212 5 39 30 16 20 (real; a landline).
- The hotel has NO WhatsApp, so there is no WhatsApp button or form on the site (removed).
- `email`: hotelmiramartanger@gmail.com (real; shown on the site).
- `web3formsKey`: Web3Forms access key (account moadamraji2023@gmail.com, limited to the domain mouadamraji2020-star.github.io). Requests are sent through Web3Forms to the email of that account. FormSubmit is only a fallback when the key is empty. BEFORE GO-LIVE: create a Web3Forms form for hotelmiramartanger@gmail.com and put its key here.
- `bookingEmail` (FormSubmit fallback only): where reservation requests are SENT. TEMPORARILY set to a test address while testing. BEFORE GO-LIVE set it back to hotelmiramartanger@gmail.com and activate FormSubmit for that address.

## Facts used on the site (from the hotel's Expedia / Hotels.com listings, to be confirmed by the owner)
- Check-in 15:00–20:00, check-out until 12:00. Breakfast 08:00–11:00 is NOT included in the room rate (owner confirmed; to confirm: is it served and what does it cost?).
- Free WiFi, restaurant, 24h reception, A/C, laundry, room service, 24h security. No on-site parking, no pets, no alcohol served.
- Distances: Tanja Marina Bay 20 m, Tangier Beach: shown as "In front of the hotel" (owner wants this wording, not a distance), restaurants & cafés next door, Ibn Battouta Mall 100 m (owner confirmed), city port 0.7 km, Tanger City Mall 1 km, Grand Socco/Medina 1.3 km, Kasbah Museum 1.5 km, Cap Malabata 3 km, airport 11 km (from the owner's hotel description, read as "distance, then place").
- From the owner's hotel description: café-restaurant, 24h reception, one of the best-rated hotels for couples and families, panoramic view over the beach and marina. All rooms: A/C, flat-screen satellite TV, WiFi, minibar; laundry and room service; some rooms sea view, some city view. (The description also says "terrasse", but the owner said there is NO terrace, so it stays removed.)
- Room types: Double Sea View (queen bed), Twin Sea View, Twin City View (16 m²), Standard Triple Sea View (3 singles), Superior Triple City View.

## Open questions / to-do
1. DONE: real phone in `CONFIG`. The hotel has no WhatsApp (button and form removed).
2. Confirm which room photos are really sea view vs city view.
3. Superior Triple: the listing says 3 single beds, but its photo shows 1 double + 1 single. Confirm and fix the text.
4. Publish on GitHub Pages, send a test reservation, activate FormSubmit.
5. Optional later: own domain (e.g. hotelmiramartanger.com) connected to GitHub Pages.
6. DONE: the WhatsApp form in Contact was replaced by a "Book now" button that opens the reservation pop-up.

## How the owner likes to work
- Explain things simply; tell him exactly what he has to do himself; avoid making him do many tiny manual steps.
- Make focused changes; don't rewrite the whole site or break features that work; keep the design consistent.
- Test changes in the browser (desktop and phone width, and in Arabic) before saying they work.
- Ask before committing or pushing to GitHub; stage files explicitly (no blind `git add .`).

## Admin page + statistics (added Nov 2026)
- Files: `admin.html` (owner-only page, English UI, no link from the public site, `noindex`), `config.js` (Supabase URL + anon key, EMPTY until connected), `supabase/setup.sql` (tables, security rules).
- Uses a NEW, separate Supabase project for the hotel (not ReviewRise). No libraries: plain `fetch` to the REST/auth endpoints.
- With `config.js` empty the site behaves exactly as before and the admin page says "Not connected yet".
- Settings (table `site_settings`, key/value): `sec_about, sec_rooms, sec_amenities, sec_dining, sec_gallery, sec_location, sec_plan, sec_contact` (false = hidden, default on), `room_r1..room_r5` (false = hidden), `reservations_on` (false = "please call us" instead of the form), `banner_on` + `banner_en/fr/ar`.
- The site reads the settings on every load (last known settings are cached in localStorage so it applies instantly).
- Statistics (table `events`): anonymous only (visit, section_view, book_click, request_sent + language, device, referrer host, room, nights, guests, random per-tab session id). NO names, e-mails or phone numbers. Skipped when the browser sends Do Not Track.
- Security: only the e-mail written in `public.is_admin()` (setup.sql) can change settings or read events (Row Level Security). Turn OFF "Allow new users to sign up" in Supabase Auth. The anon key in config.js is public by design.
- Risk: anyone can insert fake events (spam the statistics); they cannot read or change anything else.
- Admin page v2 (Nov 2026): EN/FR/AR (RTL for Arabic, choice remembered in localStorage `mz_admin_lang`; all texts in the `I18N` object inside admin.html). Statistics: KPI cards with change vs the previous period + sparklines, plain-language insights, visits/requests chart with hover tooltip (hourly for "Today"), visit→request funnel, sources, language/device donuts, room performance, sections reached, busiest hours/weekdays, latest requests, CSV export (anonymous event data only).

## Photo manager (added Dec 2026) — owner manages photos from admin.html > Photos
- Files: `supabase/photos.sql` (table `site_photos` + public storage bucket `site-images`; run once in the hotel-miramar SQL Editor, after `setup.sql`). Code: "Photos" tab in `admin.html`; `applyPhotos()` / `buildSlider()` in `index.html`.
- Sections: `gallery`, `dining`, `r1`..`r5` (room cards; first photo = cover, the rest = the card's slider).
- First use: Admin > Photos > "Import the current photos" copies the built-in photo list (paths `images/...`) into `site_photos` and sets `photos_managed = true`. Until then the website uses the built-in photos (nothing changes).
- After that the website shows exactly what the admin page lists (an empty section stays empty). Uploaded photos are resized in the browser to max 1600 px (never cropped), saved as JPEG in storage `site-images/<section>/<timestamp>-<random>.jpg`.
- Deleting a built-in photo only removes it from the list (the file stays in the repo, harmless). Deleting an uploaded photo also deletes its file from storage.
- Safety nets: the website caches the last photo list (localStorage `mz_photos`); if Supabase is unreachable it shows the cached or built-in photos.
- Limits: Supabase free plan = 1 GB storage (about 5,000 photos of this size) and projects can pause after a week without any activity (visits count as activity).

## Protections + polish (added Dec 2026)
- `supabase/protect.sql` (run once in hotel-miramar SQL Editor): adds `site_photos.deleted_at` (30-day photo trash; the website's anon policy hides trashed photos) and table `room_blocks` (blocked dates per room, no personal data).
- Without protect.sql everything still works: deleting a photo is permanent (admin shows a note) and blocked dates show "not set up".
- Trash: delete = set `deleted_at`; Restore = clear it; "Delete forever" and photos older than 30 days are erased (row + storage file).
- Blocked dates: admin tab "Availability". A block covers nights date_from..date_to; the booking form greys out a room if the stay (check-in .. check-out-1) overlaps (`isBlocked()` in index.html). The booking bar itself does not check dates, the pop-up does.
- Backup: Controls tab > "Download a backup" (settings, photo lists, blocked dates as JSON; photo files stay in storage) and "Restore from a backup file" (validated, asks first).
- Help tab: 7-topic guide in EN/FR/AR (`HELP` object in admin.html). "Last change saved" line on the Controls tab.
- Not done yet: two login roles (owner/reception), photo captions, two-step sign-in.

## Rooms manager (added Dec 2026): admin > Rooms ("Add a room" button, rename categories, edit, reorder, delete)
- `supabase/rooms.sql` (run once in hotel-miramar, after setup/photos/protect): table `site_rooms` (key r1..r999, names/descriptions/beds in en/fr/es/ar, capacity 1-8, view sea|city|none, sort) and relaxes the old "only r1..r5" checks on `site_photos.section` and `room_blocks.room` so new rooms (r6, r7, ...) can have photos and blocked dates.
- First use: Admin > Rooms > "Import the current rooms" (needs the photos imported first). It copies the 5 built-in rooms (texts taken from the `T` translation table, saved in `BUILTIN_ROOMS` in admin.html) and sets `rooms_managed = true`. The "16 m²" chip of the original Twin City card is not kept.
- When `rooms_managed` AND `photos_managed` are true, index.html rebuilds the room cards, the quick-booking room list and the guest lists (up to the largest capacity) from `site_rooms` (`buildRoomCards()`), then applies photos by room key. Otherwise the built-in HTML cards stay (nothing changes).
- Room text per language falls back to English when empty. Bed types come from a preset list (`BEDS` in admin.html) with 4 languages each.
- Deleting a room also deletes its photos (rows + storage files) and its blocked dates. Hide/show per room still uses the setting `room_<key>`. Statistics use the room key, names come from `site_rooms`.
- Cache: the website keeps the last rooms in localStorage `mz_rooms`. Backup/restore now include `rooms`.

## Account + passwords + who is an admin (added Dec 2026)
- Admin page: header button **Account** (change password: needs the current one, new one >= 8 chars with letters and numbers), **Forgot your password?** on the sign-in screen (POST /auth/v1/recover with redirect_to = the admin page; the same answer is shown for any e-mail), and a "Choose a new password" screen when the e-mail link opens the admin page (`#access_token=...&type=recovery`; expired links show a friendly message). Show/Hide on every password box.
- SUPABASE SETTINGS REQUIRED for the e-mail link (Dashboard > Authentication > URL Configuration): add `https://mouadamraji2020-star.github.io/HotelMiramar/admin.html` (and later the custom-domain admin URL) to **Redirect URLs**. Without it the link opens the wrong page.
- Limits: the built-in Supabase e-mail sender is rate-limited (a few e-mails per hour), the mail comes from Supabase in English and may land in spam. For a branded, reliable sender configure custom SMTP (e.g. Resend with the hotel's domain) in Authentication > Emails > SMTP Settings; that also unlocks editing the e-mail template.
- `supabase/admins.sql` replaces the single hard-coded e-mail in `is_admin()` by the table `site_admins` (no API access). Handover steps are written at the bottom of that file: create the owner's user in Authentication > Users, insert his e-mail into `site_admins`, he changes his password in Account, then remove the previous admin.

- Restaurant phone: `CONFIG.restaurantPhone` (+212 5 39 34 10 83) is shown in the Private occasions card and in the Contact section (class `js-rphone`). Not yet editable from the admin page (planned: Hotel details tab).


## Send from your own email (booking form)
Under the normal "Send reservation request" button the form has two extra buttons: "Open my email app" (mailto) and "Open Gmail". They open a ready-written email to CONFIG.bookingEmail (currently the TEST inbox moadamraji2023@gmail.com; switch to the hotel email at go-live). Texts: alt_or, send_mail, send_gmail (EN/FR/ES/AR).

## Domain
hotelmiramartanger.com (CapConnect). DNS: 4 A records -> 185.199.108/109/110/111.153, www CNAME -> mouadamraji2020-star.github.io. GitHub Pages custom domain saved (DNS check successful). Remaining: tick Enforce HTTPS, add the domain to Supabase redirect URLs and Web3Forms.

## Where reservation emails go (important)
- "Open my email app", "Open Gmail" and the "send it by email instead" link after an error use CONFIG.mailtoEmail = hotelmiramartanger@gmail.com (the hotel inbox).
- The main "Send reservation request" button uses Web3Forms: it still delivers to the inbox of the Web3Forms ACCOUNT that owns the key (currently the test inbox moadamraji2023@gmail.com). Changing CONFIG.bookingEmail does NOT change that. To move it to the hotel, create a Web3Forms key with hotelmiramartanger@gmail.com and paste it in CONFIG.web3formsKey.

## UPDATE: main form now uses FormSubmit -> hotel inbox
CONFIG.web3formsKey is empty, so the form uses FormSubmit and sends to CONFIG.bookingEmail = hotelmiramartanger@gmail.com. FormSubmit needs a ONE-TIME activation: the first request makes it email the hotel inbox an "Activate" link; someone must click it (check Spam). Earlier FormSubmit gave "Failed to fetch" on Moad's network; if that happens again, put the Web3Forms key back (old key is in a comment in CONFIG).

## UPDATE 2: back on Web3Forms
FormSubmit failed again from Moad's phone ("Load failed", on Wi-Fi too), so CONFIG.web3formsKey is set again. Web3Forms emails go to the inbox of the account that owns the key (test inbox moadamraji2023@gmail.com) until a key is made with hotelmiramartanger@gmail.com. The "email app"/Gmail buttons and the failure fallback link go straight to the hotel inbox. The form now gives up after 15 s and shows the fallback.

## UPDATE 3: FormSubmit ACTIVATED, main form uses it
The hotel inbox clicked 'Activate Form' on 19 Dec 2026 and received the first test request, so FormSubmit now delivers to CONFIG.bookingEmail = hotelmiramartanger@gmail.com. CONFIG.web3formsKey is empty (old test key kept in a comment). The form gives up after 15 s and shows the email/phone fallback. If the hotel changes its email address, FormSubmit must be re-activated for the new address.

## UPDATE 4: FINAL - Web3Forms key of the HOTEL
FormSubmit was unreliable from Moad's phone, so the main form uses Web3Forms again, now with a key created with hotelmiramartanger@gmail.com (form 'Hotel Miramar Reservations', site https://hotelmiramartanger.com). CONFIG.web3formsKey = ac44c485-6756-4ebb-ba23-a0b01445aa75 (public key). Requests now arrive in the hotel inbox. To change the receiving address: create a new Web3Forms key with the new address and replace CONFIG.web3formsKey.

## Emails received by the hotel are in FRENCH
Subject "Demande de réservation — Nom — JJ/MM/AAAA → JJ/MM/AAAA" and all labels (Nom du client, Téléphone, Chambre, Arrivée, Départ, Nuits, Personnes, Heure d'arrivée estimée, Message, Langue du site, À faire) are French, whatever language the guest used on the site. Same for the "Open my email app / Open Gmail" messages. Room name is the French one; dates are DD/MM/YYYY. Code: mailParts(), the `data` object and the Web3Forms payload `w` in index.html.

## Green call button in the header
Round green phone button (.btn-call in the menu on computers, .hcall next to the burger on phones/tablets). It is a tel: link to CONFIG.phone (number also shown as tooltip). Label for screen readers uses the existing "call" text in the 4 languages. CSS right after `.burger` in index.html.

Update: tapping the green call button opens a small card (#cm) with the hotel number in large text, a green "Call now" (tel: link), "Copy number" and "Close" (texts call_title, call_now, call_copy, call_copied in 4 languages). This works even where a browser blocks the phone dialer.
