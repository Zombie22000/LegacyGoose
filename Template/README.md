# LegacyGoose Mod Template

This is a template that can be installed to easily create mods with `nic.pl`.

**NOTE:** The template's Makefile doesn't contain `ARCHS` and `TARGET` values. Make sure you set them when you create a project. The preferred values can be found below.

```
# Change 6.0 to another minimum iOS version if needed.
# Change 12.4 to another SDK version if needed.
TARGET = iphone:clang:12.4:6.0

# LegacyGoose supports rootful armv7 and arm64 devices.
ARCHS = armv7 arm64
```
