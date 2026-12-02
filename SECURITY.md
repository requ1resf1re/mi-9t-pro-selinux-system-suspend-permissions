# Security Policy

## Supported version

Security reports are currently accepted for **System Suspend SELinux Permissions v1.0.4**.

## Reporting a vulnerability

Please do not publish exploitable details in a public issue.

If GitHub private vulnerability reporting is enabled for this repository, use **Security → Report a vulnerability**. If it is unavailable, do not post exploit details or sensitive logs in a public issue. Instead, open a brief issue asking the maintainer to provide a private reporting channel.

Include, where possible:

- The affected module version.
- Device model and codename.
- ROM, Android version, and Magisk version.
- Relevant installer output or sanitized logs.
- A concise description of the security impact and steps to reproduce.

Do not include passwords, account credentials, device unlock codes, personal data, or other secrets.

## Scope

This project adds eight read-only SELinux allow rules for the Android `system_suspend` domain. The rules are based on SELinux type labels rather than individual filesystem paths. Reports involving unexpectedly broad access, installer behaviour, policy changes, or unintended access are relevant.

Unrelated SELinux denials from other domains are not automatically caused by this module. Please identify the affected domain and permission when reporting an issue.

## Response

Reports will be reviewed as time and availability permit. Please allow maintainers reasonable time to investigate before publicly disclosing an unpatched vulnerability.
