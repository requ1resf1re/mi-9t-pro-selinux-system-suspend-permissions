# v1.0.4 validation record

## Tested environment

- Device: Xiaomi Mi 9T Pro Global
- Device/codename: `raphael_global` / `raphael`
- ROM: MIUI 12.5.2 Global
- Android: 11
- Magisk: 31.1

## Checks performed after installation and reboot

- [x] Module directory exists at `/data/adb/modules/system_suspend_permissions/`.
- [x] Module contains `module.prop` and `sepolicy.rule`.
- [x] SELinux reports `Enforcing`.
- [x] All eight intended rules are present in the live policy.
- [x] No `system_suspend` AVC denials were found in the checked kernel log.

## Interpretation

These checks establish that v1.0.4 installed and loaded as intended on the tested configuration. They do not establish compatibility with other devices or prove that every unrelated SELinux denial on the phone is resolved.

The module is limited to the `system_suspend` domain. Denials from other domains, including `batteryd` or applications, are outside its scope and should be investigated independently.

## Release artifact

- File: `system_suspend_permissions_v1.0.4_R1.zip`
- SHA-256: `f42e568a33d1f8690fe69772db6b943b52a1a6fb30c5d18e8c53150c628b236b`
