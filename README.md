# House of Flames — Rwanda 2027

A responsive, browser-only registration experience for the 16–19 June 2027 trip.

## Run locally

From this folder, run:

```sh
python3 -m http.server 8001
```

Then open [http://localhost:8001](http://localhost:8001).

## Supabase setup

The final registration step inserts a row into `public.retreat_registrations`. Before collecting registrations, run the migration in `supabase/migrations/20261201000000_create_retreat_registrations.sql` in the Supabase SQL Editor.

The project URL and browser-safe publishable key are read from `supabase-config.js`. The key is designed for browser use; the table migration enables row-level security and grants the public form insert access only. The browser cannot read or modify registration rows. Never put a `service_role` or `sb_secret_` key in this project.

Run the local preview with `python3 -m http.server 8001` and open [http://localhost:8001](http://localhost:8001). The Supabase client is loaded from jsDelivr, so an internet connection is needed for online submissions. Responses are also saved in browser local storage so a failed submission can be retried from the same device.

Google Sans Flex loads from Google Fonts when internet access is available; the page has system font fallbacks.

## Map artwork

The local globe uses country paths from [GuardianInteractive/world-map](https://github.com/GuardianInteractive/world-map), derived from [Natural Earth](https://www.naturalearthdata.com/). The Rwanda silhouette follows the country polygon in [glynnbird/countriesgeojson](https://github.com/glynnbird/countriesgeojson), also derived from Natural Earth; flag colours and the Kigali marker are applied in the local SVG. The SVG artwork is stored in `assets/` so the maps work without fetching map files at runtime.
