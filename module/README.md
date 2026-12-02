# System Suspend SELinux Permissions

Author: R1  
Version: 1.0.4

This Magisk module adds eight read-only SELinux permissions for the `system_suspend` domain to access generic sysfs, battery-supply, USB-supply, and USB-PD sysfs types.

It uses Magisk's standard `sepolicy.rule` mechanism. The installer resolves `MAGISKTMP` using `magisk --path` and verifies the pre-init directory before Magisk aggregates module policy files.

SELinux remains Enforcing. The module does not replace other modules' policy rules and does not include boot scripts, system overlays, or property modifications.

Tested on Xiaomi Mi 9T Pro Global (`raphael_global`), MIUI 12.5.2 Global, Android 11, Magisk 31.1.

## License

This module is distributed under the repository's [MIT License](../LICENSE). You may use, modify, and redistribute it under the terms of that license.
