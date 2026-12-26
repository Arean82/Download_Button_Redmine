# Redmine Download Button

[![Redmine](https://img.shields.io/badge/Redmine-6.0%2B-b32024?logo=redmine&logoColor=white)](https://www.redmine.org/)
[![Ruby](https://img.shields.io/badge/Ruby-3.3%2B-cc342d?logo=ruby&logoColor=white)](https://www.ruby-lang.org/)
[![License: GPLv2](https://img.shields.io/badge/License-GPLv2-blue.svg)](LICENSE)

Adds a prominent, configurable **Download** button to Redmine project sidebars, project settings, and Wiki pages so users can grab the latest release in one click.

> **Note:** This is an upgraded, Redmine 6+/7+ compatible fork of the legacy [Download button](http://subversion.andriylesyuk.com/download-button/) plugin (v0.1.1) originally authored by **Andriy Lesyuk** under the GPLv2 license.

## Requirements
- Redmine **6.0 or newer** (tested on Redmine 7.0.3 / Rails 7.2+)
- Ruby 3.3 or newer

## Features
- **Global Plugin Settings**: Enable/disable globally, pick button style (`Modern` CSS/SVG or `Classic`), theme mode (`Auto` / `Light` / `Dark`), and toggle sidebar pages (Overview, Activity, Wiki, Versions/Roadmap)
- **Sidebar Download Button**: Modern CSS/SVG button with dark mode support, optional file size/date, download counter, SHA256 checksum, and zero-JS previous releases dropdown
- **Automatic File Detection**: Picks the latest attachment from the project's most recent **closed** version (with optional fallback to open versions)
- **Manual Pinning or External URL**: Pin a specific attached file or link to any `http://` / `https://` URL (GitHub Releases, S3, CDN, etc.)
- **Customizable Label & Package Name**: Override button text, package name, and version suffix per project with live preview
- **Wiki Macro (`{{download}}`)**: Embed a download button inside any Wiki page with optional `platform` variants (e.g., Linux, Windows, macOS)
- **Issue Attachments ZIP Download**: Download all attachments on an issue as a single ZIP with permission checks (`@issue.visible?`), duplicate filename handling, temp-file cleanup, and selectable **Green / Blue / Dark** button images or text link
- **Upload & Delete Warnings**: Alerts users when uploading to an open/unversioned file area or when a pinned file is deleted/superseded
- **Permission-Controlled**: Dedicated `Manage download button` project permission
- **Zero Core Edits**: Uses standard `Module#prepend` patches — safe for Redmine upgrades

## Installation
1. Clone into your Redmine `plugins/` directory as `download`:
   ```bash
   cd $REDMINE_HOME     # your Redmine home directory (or cd /path/to/redmine )
   git clone https://github.com/Arean82/Download_Button_Redmine.git plugins/download_button
   ```
2. Run the plugin migration:
   ```bash
   bundle exec rake redmine:plugins:migrate RAILS_ENV=production
   ```
3. Restart Redmine:
   ```bash
   touch tmp/restart.txt
   ```
4. Verify under **Administration > Plugins** that **Download button** (`1.0.0`) is listed.

## Configuration

### Global Plugin Settings
Go to **Administration > Plugins > Download button > Configure**:
- **Enable download button globally**: Turn the button on/off across all projects
- **Disable per-project settings**: Hide **Project > Settings > Download**, ignore per-project overrides, and enforce global settings only
- **Default button label**: Fallback label when a project does not set a custom one
- **Button style**: Visual 3×2 selector with 6 options — `Modern Green`, `Modern Blue`, `Modern Dark`, `Modern Red`, `Modern Outline`, or `Classic (legacy)`
- **Theme mode**: `Auto (Follow System)`, `Light`, or `Dark`
- **Show button in sidebar on**: Toggle Overview, Activity, Wiki, and Versions / Roadmap
- **Additional features**:
  - Show file size & upload date
  - Show download counter
  - Show SHA256 checksum
  - Show previous releases dropdown
  - Fallback to open versions if no closed version exists
  - Enable **"Download all attachments as ZIP"** on issues
  - **Issue ZIP button style**: Visual 3×2 selector with 6 options — `Image: Green`, `Image: Blue`, `Image: Dark`, `Modern Red`, `Modern Outline`, or `Text link`

### Per-Project Settings
1. **Grant Permission**: Go to **Administration > Roles and permissions**, pick a role (e.g. *Manager*), check **Manage download button** under **Project**, and click **Save**.
2. **Prepare a Closed Version**: Create a version in **Project > Settings > Versions**, upload a release file to it under **Files**, and set the version status to **Closed**.
3. **Customize the Button**: Go to **Project > Settings > Download** to configure:
   - **Disabled**: Hide the download button for this project
   - **Label**: Button heading text (default: `Download`, max 30 chars)
   - **Package**: Subtitle text (default: project name, max 30 chars)
   - **Include version**: Append the version name (e.g. `My Project 1.0.0`)
   - **File**: `Automatic`, a specific attachment, or `External URL` (`http://` / `https://`)

### Wiki Macro
```text
{{download}}
{{download(project=my-project, label=Get, package=My App, include_version=true)}}
```

| Option | Example | Description |
|---|---|---|
| `enable` | `enable=true` | Force show/hide (`true` / `false`) |
| `project` | `project=my-project` | Target project identifier |
| `url` | `url=https://example.com/app.zip` | External download URL |
| `version_id` | `version_id=3` | Pin to a specific Version ID |
| `version` | `version=1.2.0` | Pin to a specific Version name |
| `file_id` | `file_id=42` | Pin to a specific Attachment ID |
| `file` | `file=app-1.2.0.zip` | Pin to a specific filename |
| `label` | `label=Download Now` | Custom button label (max 30 chars) |
| `package` | `package=My Tool` | Custom package name (max 30 chars) |
| `include_version` | `include_version=true` | Show/hide version suffix |
| `platform` | `platform=Linux` | Append platform label for multi-variant buttons |

## Development
- Model: `app/models/download_button.rb`
- Controller: `app/controllers/download_controller.rb` (supports HTML, JS, and Redmine API key auth)
  - `POST /projects/:id/download.json` — update project download button settings
  - `GET /issues/:id/download_attachments` — download all visible issue attachments as ZIP
- Helper: `app/helpers/download_helper.rb`
- Hook & patches: `lib/download_hook.rb`, `lib/download_projects_helper_patch.rb`, `lib/download_attachments_controller_patch.rb`, `lib/download_versions_controller_patch.rb`, `lib/download_files_controller_patch.rb`
- Migration: `db/migrate/001_create_download_buttons.rb`
- Routes: `config/routes.rb`
- Assets: `assets/stylesheets/download.css`, `assets/javascripts/download_jquery.js`
- Tests: `test/unit/download_button_test.rb`, `test/functional/download_controller_test.rb` — run with `bundle exec rake redmine:plugins:test NAME=download_button`
- CI: `.github/workflows/ci.yml` runs Ruby syntax checks and the plugin test suite against Redmine `6.0-stable`

## Compatibility
| Redmine | Supported |
|---|---|
| 6.0+ | ✅ |
| 7.0+ | ✅ |

## License
GPLv2 License — see [LICENSE](LICENSE).

- Copyright (C) Andriy Lesyuk (original plugin, v0.1.1)
- Copyright (C) 2026 Arean Narrayan (Redmine 6+/7+ upgrade & maintenance, v0.2.0+)

## Changelog
See [CHANGELOG.md](CHANGELOG.md).

## Release notes
See [RELEASE_NOTES.md](RELEASE_NOTES.md).

## Contributing
See [CONTRIBUTING.md](CONTRIBUTING.md).

## Security
See [SECURITY.md](SECURITY.md).

## Author
- **Original author (v0.1.1):** Andriy Lesyuk ([source](http://subversion.andriylesyuk.com/download-button/))
- **Redmine 6+/7+ upgrade & maintenance:** Arean Narrayan ([@Arean82](https://github.com/Arean82))
