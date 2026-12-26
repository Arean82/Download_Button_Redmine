# Changelog

All notable changes to this project will be documented in this file.

## [1.0.0] - 2026-12-26

### Added
- Full Redmine 6.0+ and 7.0+ compatibility (`requires_redmine version_or_higher: '6.0.0'`).
- Added **Disable per-project settings** global option (`disable_project_settings`) to hide **Project > Settings > Download**, ignore per-project overrides, and enforce global settings only.
- Global Plugin Settings page (`Administration > Plugins > Download button > Configure`) with global enable/disable, default label, button style, theme mode, and page toggles.
- Modern CSS/SVG download button with CSS variables and `Auto` / `Light` / `Dark` theme support.
- Optional file size, upload date, download counter, SHA256 checksum, previous releases dropdown, and open-version fallback.
- `platform` option in the `{{download}}` Wiki macro for multi-variant buttons.
- Integrated **"Download all attachments as ZIP"** for issues (`GET /issues/:id/download_attachments`) with `@issue.visible?` authorization, duplicate filename handling, safe `Tempfile` cleanup, and selectable Green/Blue/Dark button images or text link.
- Added Redmine REST API support (`accept_api_auth :edit, :issue_attachments` and JSON response on `POST /projects/:id/download.json`).
- Added GitHub Actions CI workflow (`.github/workflows/ci.yml`) running Ruby syntax checks and plugin tests against Redmine `6.0-stable`.
- Strong parameters (`download_params`) in `DownloadController`.
- Complete documentation suite (`README.md`, `CHANGELOG.md`, `RELEASE_NOTES.md`, `CONTRIBUTING.md`, `SECURITY.md`).

### Changed
- Renamed plugin folder and ID from `download` to `download_button`.
- Made `001_create_download_buttons.rb` idempotent (`table_exists?` / `index_exists?`).
- Upgraded settings page to a modernized card layout in `assets/stylesheets/download.css` with dark-mode CSS variables, 6+6 visual 3×2 button selectors, and live `Theme mode` preview.
- Trimmed empty outer padding from `zip_btn_green.jpg`, `zip_btn_blue.jpg`, and `zip_btn_dark.jpg`.
- Replaced `require_dependency` with `require_relative`.
- Replaced `alias_method_chain` and `unloadable` with `Module#prepend` in all patches.
- Updated migration to versioned `ActiveRecord::Migration[6.1]`.
- Replaced `before_filter` with `before_action`, `update_attributes` with `update`, `def validate` with `validate :validate_url_when_enabled`, and `File.exists?` with `File.exist?`.
- Replaced raw SQL string interpolation in `DownloadButton.from_options` with parameterized `where`.
- Fixed Project Settings tab action name to `:manage_download_button`.

### Removed
- Obsolete ChiliProject, Redmine 1.0x, Prototype.js, and Rails 2 compatibility branches.

## [0.1.1] - Legacy
- Maintenance release of the original Redmine 1.x / 2.x plugin by Andriy Lesyuk.

## [0.1.0] - Legacy
- Original release by Andriy Lesyuk (`http://subversion.andriylesyuk.com/download-button/`) adding a Download button to Redmine projects, a Project Settings tab, and the `{{download}}` Wiki macro.
