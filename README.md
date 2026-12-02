# Mi 9T Pro — System Suspend SELinux Permissions

A Magisk module for the Xiaomi Mi 9T Pro (codename `raphael`).

Version **1.0.4** adds narrowly scoped, read-only SELinux permissions that allow the Android `system_suspend` domain to inspect selected sysfs, battery-supply, USB-supply, and USB-PD sysfs nodes. It addresses the corresponding `system_suspend` SELinux access denials without switching SELinux to permissive mode or replacing policy rules from other modules.

## Release status

| Item | Value |
|---|---|
| Version | 1.0.4 |
| Version code | 104 |
| Status | Stable; tested on one device configuration |
| Target device | Xiaomi Mi 9T Pro Global (`raphael_global`) |
| Tested software | MIUI 12.5.2 Global, Android 11, Magisk 31.1 |
| SELinux | Enforcing |

**Compatibility:** the confirmed test is on the configuration above. Other ROMs, Android versions, Magisk versions, and devices have not been independently validated. This is not a universal Xiaomi fix.

## What it changes

The module supplies eight allow rules through Magisk's standard `sepolicy.rule` mechanism:

- `system_suspend` can open the generic `sysfs` directory and read selected `sysfs` files.
- `system_suspend` can open/read directories and read selected files labelled `vendor_sysfs_battery_supply`.
- The same directory/file access is granted for `vendor_sysfs_usb_supply`.
- The same directory/file access is granted for `vendor_sysfs_usbpd_device`.

The rules are limited to directory traversal and read-related permissions (`open`, `read`, and `getattr`). They do not grant write access.

## Safety and design

- SELinux remains **Enforcing**.
- No global permissive mode is enabled.
- No boot scripts, system overlays, or property modifications are included.
- The module does not replace the aggregate pre-init policy file or other modules' rules.
- `customize.sh` resolves Magisk's temporary directory with `magisk --path`, exports `MAGISKTMP`, and verifies the pre-init directory before Magisk aggregates module policy files.

The module is intentionally narrow. It does not attempt to silence unrelated SELinux denials from other domains.

## Installation

1. Download the v1.0.4 ZIP from the **Releases** section.
2. Open Magisk.
3. Choose **Modules → Install from storage** and select the ZIP.
4. Confirm that the installer reports the Magisk temporary directory and verifies the pre-init directory.
5. Reboot.

Use the Magisk app to install this package. Do not assume compatibility with other recovery installers.

## Verification

After reboot, check that SELinux is still enforcing:

```sh
su -c getenforce
```

Expected output:

```text
Enforcing
```

Confirm that the module is installed:

```sh
su -c 'ls -la /data/adb/modules/system_suspend_permissions'
```

Inspect the installed rules:

```sh
su -c 'cat /data/adb/modules/system_suspend_permissions/sepolicy.rule'
```

For a runtime check, inspect the live policy and kernel log for `system_suspend` denials. A lack of matching denials in a short log capture is useful evidence, but is not a substitute for testing across different workloads and sleep/wake cycles.

## Uninstallation

1. Open Magisk → **Modules**.
2. Disable or remove **System Suspend SELinux Permissions**.
3. Reboot.
4. Confirm the phone boots normally and SELinux remains enforcing.

Do not manually delete or overwrite Magisk's aggregate pre-init policy file; it may contain rules contributed by other installed modules.

## Repository layout

```text
module/
  module.prop
  customize.sh
  sepolicy.rule
docs/
  testing.md
releases/
  system_suspend_permissions_v1.0.4_R1.zip
  SHA256SUMS
CHANGELOG.md
LICENSE
SECURITY.md
TESTING.md
```

## Checksums

SHA-256 of the v1.0.4 ZIP is published in `releases/SHA256SUMS`.

## License

This repository is licensed under the [MIT License](LICENSE).

You may use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the software, subject to the MIT License conditions. Copies or substantial portions must retain the copyright and permission notice. The software is provided "as is", without warranty.
