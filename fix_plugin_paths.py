"""One-shot fix for the double-escaped backslash bug in
.flutter-plugins-dependencies on Windows in Flutter 3.41.x.

`flutter pub get` writes paths like 'C:\\\\Users\\\\...' which JSON-decode
to 'C:\\Users\\...' (literal double backslashes). Gradle's plugin loader
treats the leading '\\' as a UNC server name and fails with
"Plugin directory does not exist".

Run this AFTER `flutter pub get` and BEFORE `flutter build apk --no-pub`.
"""
import json, sys

PATH = '.flutter-plugins-dependencies'

with open(PATH, 'r') as f:
    data = json.load(f)

fixed = 0
for plat, plugins in data.get('plugins', {}).items():
    if not isinstance(plugins, list):
        continue
    for p in plugins:
        path = p.get('path', '')
        # Halve the doubled backslashes AND switch to forward slashes —
        # Java's File on Windows accepts forward slashes and JsonSlurper
        # won't double-escape them.
        if path:
            normalized = path.replace('\\\\', '\\').replace('\\', '/')
            if normalized != path:
                p['path'] = normalized
                fixed += 1

with open(PATH, 'w') as f:
    json.dump(data, f, indent=2)

print(f'fixed {fixed} plugin paths')
