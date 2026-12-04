# Kando: open the island calendar

This unofficial source branch starts at Vorssaint 3.4.5. Its only URL action is
`ilot://island/calendar`. It opens the calendar from the closed island, switches
to it from another page, and leaves it open on a repeated request. An unrelated
URL is ignored. The route does not change the reopening preference, enable
features, grant Calendar access, or return event data.

Once the modified app is installed and registered on macOS, configure a Kando
button with **Close Menu** followed by **Open URI** → `ilot://island/calendar`.
Until then, keep the existing keyboard workflow; the official app does not
handle this URL.

## Protect the existing installation

- Keep the official app and its original profile. Do not use a release build's
  `--install` option as a replacement for the official app.
- For a migration, keep a local backup and use the app's portable settings
  export/import. Compare the enabled features and hotkeys before switching.
  Never add the exported settings, raw preferences, or personal data to Git.
- Do not run both app interfaces together: even separate preference domains
  do not isolate global shortcuts and system controls. macOS privacy grants
  belong to a signed app and may need approval again. Roll back by quitting
  the fork and reopening the original.
- This branch is source for testing, not a signed distribution. Before shipping
  a separate app, isolate its profile, branding, update channel and helper as
  required by [the upstream trademark policy](../TRADEMARKS.md).

Run the island tests with `./build.sh --test-suite=notch`.
