# Release Notes

## v1.0.0 (2026-12-26)

This release modernizes the legacy **Download Button** plugin (v0.1.1) for **Redmine 6.0+** and **Redmine 7.0+** (Rails 7.2+ / Ruby 3.3+ / Zeitwerk).

### Highlights
- Drop-in compatibility with Redmine 6+ and 7+.
- Global plugin settings page (`Administration > Plugins > Download button > Configure`), including **Disable per-project settings** to enforce global-only configuration.
- Modern CSS/SVG download button with Light/Dark/Auto theme support.
- File size, upload date, download counter, SHA256 checksum, previous releases dropdown, and open-version fallback.
- Integrated **Download all attachments as ZIP** for issues with `@issue.visible?` authorization, duplicate filename handling, safe temp-file cleanup, and selectable Green/Blue/Dark button images.
- Renamed plugin ID/folder to `download_button` with an idempotent migration.
- Modernized settings page with dark-mode CSS variables, 6+6 visual 3×2 button selectors, and live theme preview.
- Removed obsolete ChiliProject, Redmine 1.x, and Prototype.js code and legacy assets.
- Added Redmine REST API support (`accept_api_auth` on `POST /projects/:id/download.json` and `GET /issues/:id/download_attachments`).
- Added unit/functional tests and GitHub Actions CI (syntax check + plugin test suite on Redmine `6.0-stable`).

### Upgrade Instructions
1. Pull or copy the `0.2.0` files into `plugins/download`.
2. Run `bundle exec rake redmine:plugins:migrate RAILS_ENV=production`.
3. Restart Redmine.
