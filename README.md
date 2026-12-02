# Mi 9T Pro — System Suspend SELinux Permissions

A narrowly scoped Magisk module for the Xiaomi Mi 9T Pro (\`raphael\`) that grants the Android \`system_suspend\` SELinux domain read-only access to selected sysfs interfaces used for battery, USB and USB-PD information.

**Stable release:** v1.0.4  
**Author:** R1  
**Repository visibility:** Private

## What it changes

The module adds eight SELinux allow rules through Magisk's standard \`sepolicy.rule\` mechanism. The rules permit directory opening/reading and file metadata/read access for these SELinux types:

- \`sysfs\`
- \`vendor_sysfs_battery_supply\`
- \`vendor_sysfs_usb_supply\`
- \`vendor_sysfs_usbpd_device\`

It is limited to the \`system_suspend\` domain. It does not set SELinux to permissive, replace the aggregate policy file, change system properties, or install boot/service scripts.

## Tested configuration

The v1.0.4 release was installed and reboot-tested on this configuration:

- Xiaomi Mi 9T Pro Global (\`raphael_global\`)
- MIUI 12.5.2 Global / Android 11
- Magisk 31.1
- SELinux Enforcing

After reboot, all eight rules were present in the live policy and no \`system_suspend\` AVC denials were found in the verification check. This is a device-specific test result, not a claim of compatibility with every Xiaomi device or ROM.

## Installation

1. Download \`releases/system_suspend_permissions_v1.0.4_R1.zip\` from this repository.
2. Open Magisk and choose **Modules → Install from storage**.
3. Select the ZIP and allow installation to finish.
4. Reboot.
5. Confirm that SELinux remains Enforcing and that the module is enabled.

Do not manually replace \`/data/unencrypted/magisk/sepolicy.rule\`: Magisk aggregates policy rules from enabled modules, and replacing that file can discard rules belonging to other modules.

## Verification

With ADB or a root shell:

\`\`\`sh
getenforce
ls -l /data/adb/modules/system_suspend_permissions/
su -c 'magiskpolicy --print | grep system_suspend'
su -c 'dmesg | grep "avc: denied" | grep "scontext=u:r:system_suspend:s0"'
\`\`\`

Expected: \`getenforce\` reports \`Enforcing\`; the module directory contains \`module.prop\` and \`sepolicy.rule\`; the live policy includes the eight rules. An empty final command output means no matching denials were present in the readable kernel log at that time.

## Removal

Disable or remove **System Suspend SELinux Permissions** from Magisk's Modules page, then reboot. Do not remove or edit other modules' policy files.

## Repository layout

- \`module/\` — source files installed by the Magisk module
- \`releases/\` — original installable ZIP archive
- \`CHANGELOG.md\` — release history
- \`TESTING.md\` — device-specific validation notes

## Scope and licensing

This repository is intended to document and preserve the tested v1.0.4 package. No open-source licence is granted; all rights are reserved by the author unless a licence is added separately.
