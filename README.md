# Mi 9T Pro — System Suspend SELinux Permissions

A Magisk module for the Xiaomi Mi 9T Pro (codename `raphael`).

Version **1.0.4** adds eight read-only SELinux allow rules for the Android `system_suspend` domain. The rules grant access according to SELinux type labels (not individual file paths) for generic sysfs and selected vendor sysfs types associated with battery, USB, and USB-PD supplies. The change addresses observed `system_suspend` access denials without switching SELinux to permissive mode or replacing policy rules from other modules.

## Release status

| Item | Value |
|---|---|
| Version | 1.0.4 |
| Version code | 104 |
| Status | Stable; tested on one device configuration |
| Target device | Xiaomi Mi 9T Pro Global (`raphael_global`) |
| Tested software | MIUI 12.5.2 Global, Android 11, Magisk 31.1 |
| SELinux | Enforcing |

**Compatibility:** the confirmed test is on the configuration above. Other ROMs, Android versions, Magisk versions, and devices have not been independently validated. This is not a universal Xiaomi fix. See [TESTING.md](TESTING.md) for the recorded test and its limitations.

## What it changes

The module supplies eight allow rules through Magisk's standard `sepolicy.rule` mechanism:

- For the generic `sysfs` type, `system_suspend` receives directory `open` permission and file `getattr`, `open`, and `read` permissions.
- For `vendor_sysfs_battery_supply`, `vendor_sysfs_usb_supply`, and `vendor_sysfs_usbpd_device`, it receives directory `open`/`read` and file `getattr`/`open`/`read` permissions.

The rules grant only the directory and file permissions listed above. They do not grant write access. **Important:** SELinux rules are type-based, not path-based. In particular, the generic `sysfs` file rule applies to files carrying the `sysfs` label, not just the exact nodes observed during debugging. The rules are limited to the `system_suspend` domain, but the labels may cover more than one filesystem path.

## Safety and design

- SELinux remains **Enforcing**.
- No global permissive mode is enabled.
- No post-fs-data, service, or other boot-time scripts, system overlays, or property modifications are installed.
- The module does not replace the aggregate pre-init policy file or other modules' rules.
- `customize.sh` runs during installation. It resolves Magisk's temporary directory with `magisk --path`, exports `MAGISKTMP`, and verifies the pre-init directory before Magisk processes the module's policy file.
- The ZIP includes a Magisk installer entry point under `META-INF`; the module is intended to be installed through the Magisk app.

The rules are restricted to the `system_suspend` domain, but they are type-based rather than path-specific. They do not attempt to silence unrelated SELinux denials from other domains.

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

For a runtime check, inspect the live policy and kernel log for `system_suspend` denials. A lack of matching denials in a limited log capture only means none were observed in that capture; it does not prove that every relevant access path or workload has been tested. Repeat checks during normal use and across multiple sleep/wake cycles.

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
  README.md
  META-INF/
    com/google/android/
      update-binary
      updater-script
docs/
  testing.md
releases/
  system_suspend_permissions_v1.0.4_R1.zip
  SHA256SUMS
CHANGELOG.md
LICENSE
LICENSES/
  GPL-3.0.txt
SECURITY.md
TESTING.md
THIRD_PARTY_NOTICES.md
```

## Checksums

SHA-256 of the v1.0.4 ZIP is published in `releases/SHA256SUMS`.

## License

Original project-authored material is licensed under the [MIT License](LICENSE). You may use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of that material, provided the copyright and permission notice are retained. The software is provided "as is", without warranty.

Third-party components remain subject to their own licences; the MIT License does not replace or override those terms. The `module/META-INF/com/google/android/update-binary` installer wrapper is adapted from Magisk's official module installer script and is covered by GPL-3.0-or-later. The full GPL text and attribution are provided in [LICENSES/GPL-3.0.txt](LICENSES/GPL-3.0.txt) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). Magisk-provided `util_functions.sh` is loaded from the installed Magisk environment and is not bundled separately in this repository.
