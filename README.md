# Ledger — Personal Statement Analyzer

Static single-file app. Bank statement PDF parsing runs client-side (PDF.js);
data is stored in a personal Supabase project (separate from any other
business systems) so it's usable from multiple devices under one login.

## Setup
1. Fill in `SUPABASE_URL` and `SUPABASE_ANON_KEY` near the top of the
   `<script>` block in `index.html` (Supabase dashboard → Settings → API).
2. Run `supabase/ledger_schema.sql` against that project if you haven't already.
3. Deploy `index.html` as a static site (Cloudflare Pages / Vercel / Netlify —
   no build step needed).
