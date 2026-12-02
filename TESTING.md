# v1.0.4 validation record

## Test device

- Device: Xiaomi Mi 9T Pro Global
- Codename: `raphael`
- ROM: MIUI 12.5.2 Global
- Android: 11
- Magisk: 31.1
- SELinux mode: Enforcing

## Installation and reboot checks

The v1.0.4 ZIP was installed through the Magisk app. The installer reported the resolved Magisk temporary directory and verified the pre-init directory:

```text
R1: Magisk temporary directory: /debug_ramdisk
R1: Verified pre-init directory: /debug_ramdisk/.magisk/preinit
Installing custom sepolicy rules
Done
```

After reboot, the following were confirmed:

- SELinux reported `Enforcing`.
- The module directory existed at `/data/adb/modules/system_suspend_permissions/`.
- The installed `sepolicy.rule` contained all eight intended rules.
- The live policy contained the expected permissions.
- The verification check found no matching `system_suspend` AVC denials in the available kernel log.

## Scope of this result

This is a successful test on one specific device/software configuration. It does not establish compatibility with other devices, ROMs, Android releases, or Magisk versions.

The test does not establish that unrelated SELinux denials from other domains are fixed. No broad SELinux permissions or permissive-mode changes are part of this module.
