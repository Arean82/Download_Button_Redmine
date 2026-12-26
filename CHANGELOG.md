# Changelog

All notable changes to this project will be documented in this file.

## [0.2.0] - 2026-12-26

### Added
- Full Redmine 6.0+ and 7.0+ compatibility (`requires_redmine version_or_higher: '6.0.0'`).
- Strong parameters (`download_params`) in `DownloadController`.
- Complete documentation suite (`README.md`, `CHANGELOG.md`, `RELEASE_NOTES.md`, `CONTRIBUTING.md`, `SECURITY.md`).

### Changed
- Replaced `require_dependency` with `require_relative`.
- Replaced `alias_method_chain` and `unloadable` with `Module#prepend` in all patches.
- Updated migration to versioned `ActiveRecord::Migration[6.1]`.
- Replaced `before_filter` with `before_action`, `update_attributes` with `update`, `def validate` with `validate :validate_url_when_enabled`, and `File.exists?` with `File.exist?`.
- Replaced raw SQL string interpolation in `DownloadButton.from_options` with parameterized `where`.
- Fixed Project Settings tab action name to `:manage_download_button`.

### Removed
- Obsolete ChiliProject, Redmine 1.0x, Prototype.js, and Rails 2 compatibility branches.

## [0.1.1] - Legacy
- Original release by Andriy Lesyuk for Redmine 1.x / 2.x.
