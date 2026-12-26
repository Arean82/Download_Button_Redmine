# Security Policy

## Supported versions

| Version | Supported |
|---|---|
| 1.0.x | Yes |
| < 1.0.0 | No |

## Reporting a vulnerability

Please do **not** open a public issue for security problems.

Report privately through GitHub Security Advisories:

<https://github.com/Arean82/Download_Button_Redmine/security/advisories/new>

Include, where possible:

- the affected version and Redmine version
- steps to reproduce
- the expected and observed behaviour
- any proof of concept

You will get an acknowledgement as soon as the report is reviewed. Please allow time to investigate and prepare a fix before any public disclosure.

## Scope

This plugin adds a `DownloadButton` model, `download_buttons` table, `POST projects/:id/download` route, `DownloadController`, view hooks, and controller/helper patches. It does not handle credentials, tokens, or secrets.

Relevant security areas:

- authorization on `DownloadController#edit` and project permission checks (`:manage_download_button`)
- strong parameters and URL validation (`http://` / `https://` only) in `DownloadButton`
- parameterized queries in `DownloadButton.from_options`
- output escaping in views and the `{{download}}` Wiki macro

## Security practices

- Mass assignment is restricted via strong parameters (`download_params`) in `DownloadController`.
- Database queries in `DownloadButton.from_options` use parameterized `where` conditions rather than raw SQL interpolation.
- External URLs are validated to allow only `http://` and `https://` schemes.
- User-facing output is escaped through ERB helpers (`h`, `j`).
- No secrets, tokens, or credentials are stored or logged by the plugin.
