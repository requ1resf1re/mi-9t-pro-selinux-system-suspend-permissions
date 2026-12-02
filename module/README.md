# System Suspend SELinux Permissions

Author: R1  
Version: 1.0.4

This Magisk module adds eight read-only SELinux allow rules for the `system_suspend` domain. The rules apply to objects carrying the generic `sysfs`, `vendor_sysfs_battery_supply`, `vendor_sysfs_usb_supply`, and `vendor_sysfs_usbpd_device` SELinux types. They are type-based rather than restricted to individual file paths.

It uses Magisk's standard `sepolicy.rule` mechanism. The installer resolves `MAGISKTMP` using `magisk --path` and verifies the pre-init directory before Magisk aggregates module policy files.

SELinux remains Enforcing. The module does not replace other modules' policy rules and does not install post-fs-data, service, or other boot-time scripts, system overlays, or property modifications.

The rules grant directory `open`/`read` and file `getattr`/`open`/`read` permissions only; they do not grant write access. Because SELinux permissions are type-based, a rule can apply to multiple paths carrying the same label. The generic `sysfs` file rule is broader than a list of individually selected nodes, although it remains limited to the `system_suspend` domain.

Tested on Xiaomi Mi 9T Pro Global (`raphael_global` / `raphael`), MIUI 12.5.2 Global, Android 11, Magisk 31.1. Other configurations have not been validated.

## License

Original project-authored module files are licensed under the repository's [MIT License](../LICENSE). The `META-INF/com/google/android/update-binary` installer wrapper is adapted from Magisk and is covered by GPL-3.0-or-later; see [THIRD_PARTY_NOTICES.md](../THIRD_PARTY_NOTICES.md) and [LICENSES/GPL-3.0.txt](../LICENSES/GPL-3.0.txt).
