# Release Notes

## v0.2.0 (2026-12-26)

This release modernizes the legacy **Download Button** plugin (v0.1.1) for **Redmine 6.0+** and **Redmine 7.0+** (Rails 7.2+ / Ruby 3.3+ / Zeitwerk).

### Highlights
- Drop-in compatibility with Redmine 6+ and 7+.
- Modern Rails conventions (`Module#prepend`, strong parameters, versioned migrations, parameterized queries).
- Removed obsolete ChiliProject, Redmine 1.x, and Prototype.js code.
- Added complete project documentation.

### Upgrade Instructions
1. Pull or copy the `0.2.0` files into `plugins/download`.
2. Run `bundle exec rake redmine:plugins:migrate RAILS_ENV=production`.
3. Restart Redmine.
