# LegacyGoose

LegacyGoose is an iOS tweak based on [Desktop Goose by Sam Chiet](https://samperson.itch.io/desktop-goose), and [MobileGoose by pixelomer](https://github.com/pixelomer/MobileGoose). It creates a goose on your screen that runs around, blocks you from typing by walking on your keyboard and brings you memes and notes.

![Goose](Screenshot.png)

## Building on WSL

Set `THEOS` to your Theos installation and ensure `$THEOS/sdks/iPhoneOS12.4.sdk` exists. Build from the WSL filesystem (for example, `~/LegacyGoose`) rather than `/mnt/c` so package file permissions are preserved:

```sh
export THEOS=~/theos
make clean && make package
```

The package targets rootful iOS 6.0+ with armv7 and arm64 slices.

## Featured on

- []()

## was this port vibecoded/coded with ai

yes