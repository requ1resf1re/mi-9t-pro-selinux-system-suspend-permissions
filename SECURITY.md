# Security Policy

## Supported version

Security reports are currently accepted for **System Suspend SELinux Permissions v1.0.4**.

## Reporting a vulnerability

Please do not publish exploitable details in a public issue.

If GitHub private vulnerability reporting is enabled for this repository, use the **Security → Report a vulnerability** option. If that option is unavailable, contact the repository maintainer privately through GitHub.

Include, where possible:

- The affected module version.
- Device model and codename.
- ROM, Android version, and Magisk version.
- Relevant installer output or sanitized logs.
- A concise description of the security impact and steps to reproduce.

Do not include passwords, account credentials, device unlock codes, personal data, or other secrets.

## Scope

This project adds a limited set of SELinux allow rules for the Android `system_suspend` domain. Reports involving unexpected permissions, installer behaviour, policy changes, or unintended access are relevant.

Unrelated SELinux denials from other domains are not automatically caused by this module. Please identify the affected domain and permission when reporting an issue.

## Response

Reports will be reviewed as time and availability permit. Please allow maintainers reasonable time to investigate before publicly disclosing an unpatched vulnerability.
