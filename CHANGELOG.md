# Changelog

All notable changes to this project are recorded here.

## [1.0.4] — Stable

- Correctly resolve the Magisk temporary directory using `magisk --path`.
- Export `MAGISKTMP` before Magisk aggregates module policy files.
- Verify that the Magisk pre-init directory exists before installation continues.
- Add eight read-only SELinux rules for `system_suspend` access to generic sysfs, battery-supply, USB-supply, and USB-PD sysfs types. These rules are type-based, not restricted to individual filesystem paths.
- Preserve Magisk's normal aggregation of policy rules from enabled modules.

This release was installed and reboot-tested on a Xiaomi Mi 9T Pro Global running MIUI 12.5.2 Global / Android 11 with Magisk 31.1.
