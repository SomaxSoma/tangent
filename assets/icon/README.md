# Launcher icon

Drop the app icon at `icon.png` in this directory. Square, ≥ 1024×1024 px,
solid background (no transparency) for the cleanest cross-platform output.

After the file lands, generate the platform-specific assets:

```bash
dart run flutter_launcher_icons         # android / ios / web / windows
dart run flutter_native_splash:create   # cold-boot splash assets
```

Configuration lives in `pubspec.yaml` under `flutter_launcher_icons:` and
`flutter_native_splash:`.
