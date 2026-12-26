# Redmine Download Button Plugin

**A modern, Redmine 6+ & 7+ compatible plugin that adds a prominent Download button to your project sidebar, project settings, and Wiki pages.**

- **Plugin ID:** `download`
- **Version:** `0.2.0`
- **Compatibility:** Redmine `6.0.0` and higher (tested on Redmine `7.0.3` / Rails `7.2+`)
- **Repository:** https://github.com/Arean82/Download_Button_Redmine.git
- **Original Author:** Andriy Lesyuk (v0.1.1, legacy Redmine 1.x/2.x)
- **License:** GPLv2 (see [LICENSE](LICENSE))

---

## Table of Contents

1. [What This Plugin Does](#what-this-plugin-does)
2. [Requirements](#requirements)
3. [Quick Installation (Step-by-Step)](#quick-installation-step-by-step)
4. [First-Time Setup in Redmine](#first-time-setup-in-redmine)
5. [How to Use the Plugin](#how-to-use-the-plugin)
   - [Project Sidebar Button](#project-sidebar-button)
   - [Wiki Macro (`{{download}}`)](#wiki-macro-download)
   - [Configuring Per-Project Settings](#configuring-per-project-settings)
6. [How File Selection Works](#how-file-selection-works)
7. [Upgrading from Older Versions](#upgrading-from-older-versions)
8. [Uninstallation](#uninstallation)
9. [Troubleshooting](#troubleshooting)
10. [What Changed in v0.2.0](#what-changed-in-v020)

---

## What This Plugin Does

This plugin gives your Redmine projects a clean, one-click **Download** button so users do not have to dig through the **Files** tab to find the latest release.

- Adds a **Download** button to the sidebar on **Overview**, **Activity**, **Wiki**, and **Roadmap** pages.
- Automatically picks the latest file from the project's most recent **closed version** — or lets you pin a specific file or link to an **external URL** (e.g., GitHub Releases, S3, CDN).
- Adds a **Download** tab inside **Project Settings** so project managers can customize the button label, package name, version display, and target file.
- Provides a **`{{download}}` Wiki macro** to embed a download button directly inside any Wiki page or issue description.
- Shows helpful warnings when uploading files to an open version or non-versioned file area, or when a pinned file is deleted/superseded.

---

## Requirements

- **Redmine:** `6.0.0` or newer (including Redmine `7.x`)
- **Ruby / Rails:** Whatever version your Redmine 6+/7+ installation uses
- **Database:** Any database supported by Redmine (PostgreSQL, MySQL/MariaDB, SQLite)
- **Permissions:** Shell access to your Redmine server to install the plugin and run migrations

---

## Quick Installation (Step-by-Step)

> **Important:** Always install the plugin folder with the exact name `download` inside Redmine's `plugins/` directory.

### Option A: Install from GitHub (Recommended)

1. Go to your Redmine `plugins` directory:
   ```bash
   cd /data/redmine/plugins
   ```

2. Clone the repository into a folder named `download`:
   ```bash
   git clone https://github.com/Arean82/Download_Button_Redmine.git download
   ```

3. Run the plugin database migration (replace `production` if you use another environment):
   ```bash
   cd /data/redmine
   bundle exec rake redmine:plugins:migrate RAILS_ENV=production
   ```

4. Restart your Redmine application server (for example, Puma/Systemd/Passenger/Docker):
   ```bash
   # Example if using systemd:
   sudo systemctl restart redmine

   # Or if using Passenger:
   touch /data/redmine/tmp/restart.txt
   ```

5. Verify the installation in Redmine:
   - Log in as an **Administrator**.
   - Go to **Administration → Plugins**.
   - Confirm **Download button** version **0.2.0** is listed.

---

### Option B: Manual Copy (Already Upgraded Local Folder)

If you already have the folder on disk at `/data/redmine/plugins/download`:

```bash
cd /data/redmine
bundle exec rake redmine:plugins:migrate RAILS_ENV=production
touch /data/redmine/tmp/restart.txt
```

---

## First-Time Setup in Redmine

1. **Grant the Permission:**
   - Go to **Administration → Roles and permissions**.
   - Select the role that should configure download buttons (e.g., *Manager*).
   - Under **Project**, check **Manage download button**.
   - Click **Save**.

2. **Create a Closed Version (for automatic file detection):**
   - Open your project → **Settings → Versions** → **New version**.
   - Create a version (e.g., `1.0.0`).
   - Upload your release file under **Files**, making sure to attach it to that version.
   - Edit the version and set its **Status** to **Closed**.

3. **Configure the Button:**
   - Go to your project → **Settings → Download**.
   - Review the live preview, customize options if desired, and click **Save**.

---

## How to Use the Plugin

### Project Sidebar Button

Once a project has a **closed version with an attached file** (or an external URL configured), the Download button automatically appears in the right-hand sidebar on:
- Project Overview
- Activity
- Wiki
- Versions / Roadmap

### Wiki Macro (`{{download}}`)

You can embed a download button in any Wiki page using the `{{download}}` macro:

```text
{{download}}
```

Or pass optional arguments to customize it:

```text
{{download(project=my-project, label=Get, package=My App, include_version=true)}}
```

#### Available Macro Options

| Option | Example | Description |
| --- | --- | --- |
| `enable` | `enable=true` / `enable=false` | Force show or hide the button. |
| `project` | `project=my-project` | Project identifier to link to (defaults to current project). |
| `url` | `url=https://example.com/app.zip` | Override with a custom external download URL. |
| `version_id` | `version_id=3` | Pin to a specific Version ID. |
| `version` | `version=1.2.0` | Pin to a specific Version name. |
| `file_id` | `file_id=42` | Pin to a specific Attachment ID. |
| `file` | `file=app-1.2.0.zip` | Pin to a specific filename inside the project's versions. |
| `label` | `label=Download Now` | Custom button label (max 30 characters). |
| `package` | `package=My Tool` | Custom package name (max 30 characters). |
| `include_version` | `include_version=true` | Show or hide the version number after the package name. |

### Configuring Per-Project Settings

Inside **Project → Settings → Download**:

- **Disabled:** Hides the download button for the project.
- **Label:** Button heading text (defaults to `Download`).
- **Package:** Subtitle text (defaults to the project name).
- **Include version:** Appends the version name (e.g., `My Project 1.0.0`).
- **File:**
  - `Automatic` — always points to the latest file in the most recent closed version.
  - Specific file — pins the button to a chosen attachment.
  - `External URL` — points the button to any `http://` or `https://` URL.

---

## How File Selection Works

1. If an **External URL** is selected (`file_id < 0`), the button links directly to that URL.
2. If a **Specific File** is selected (`file_id > 0`), the button links to that attachment.
3. If **Automatic** is selected (`file_id = 0`), the plugin finds the latest **closed** version that has at least one attachment and links to its last uploaded file.

---

## Upgrading from Older Versions

If you are upgrading from v0.1.x:

1. Back up your database and existing plugin folder.
2. Replace `plugins/download` with the v0.2.0 files.
3. Run:
   ```bash
   cd /data/redmine
   bundle exec rake redmine:plugins:migrate RAILS_ENV=production
   ```
4. Restart Redmine.

---

## Uninstallation

1. Roll back the plugin database migration:
   ```bash
   cd /data/redmine
   bundle exec rake redmine:plugins:migrate NAME=download VERSION=0 RAILS_ENV=production
   ```
2. Remove the plugin folder:
   ```bash
   rm -rf /data/redmine/plugins/download
   ```
3. Restart Redmine.

---

## Troubleshooting

- **Button does not appear in the sidebar:**
  - Make sure the project has at least one **Closed** version with an attached file (or an external URL set in **Settings → Download**).
  - Verify the button is not set to **Disabled** in **Settings → Download**.
- **Download tab is missing from Project Settings:**
  - Ensure your role has the **Manage download button** permission enabled under **Administration → Roles and permissions**.
- **Error after installing or upgrading:**
  - Confirm the folder is named exactly `plugins/download` (not `Download_Button_Redmine` or `download-button`).
  - Run `bundle exec rake redmine:plugins:migrate RAILS_ENV=production` and restart Redmine.
- **Permission denied on server:**
  - Ensure the Redmine user owns the plugin directory:
    ```bash
    sudo chown -R redmineuser:sharedgroup /data/redmine/plugins/download
    ```

---

## What Changed in v0.2.0

- Upgraded for **Redmine 6+ / 7+ (Rails 7.2+ / Ruby 3+ / Zeitwerk)**.
- Replaced legacy `require_dependency`, `unloadable`, and `alias_method_chain` with `require_relative` and `Module#prepend`.
- Updated migration to versioned `ActiveRecord::Migration[6.1]`.
- Removed `attr_protected` and added strong parameters (`download_params`) in `DownloadController`.
- Replaced `before_filter` with `before_action`, `update_attributes` with `update`, `def validate` with `validate :validate_url_when_enabled`, and `File.exists?` with `File.exist?`.
- Replaced raw SQL string interpolation in `DownloadButton.from_options` with parameterized `where`.
- Removed obsolete ChiliProject, Redmine 1.0x, Prototype.js, and Rails 2 compatibility branches.
- Fixed the Project Settings tab action name to match `:manage_download_button`.
- Added `requires_redmine version_or_higher: '6.0.0'`.
