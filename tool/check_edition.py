#!/usr/bin/env python3
"""Check that the fixed Flutter edition matches all native installation identities."""
from pathlib import Path
import re
root = Path(__file__).resolve().parents[1]
match = re.search(r"atlasDefaultEdition = '(solo|team)'", (root / 'lib/edition/edition_defaults.dart').read_text())
if not match:
    raise SystemExit('A fixed solo/team edition is required.')
edition = match.group(1)
identity = f'com.neuradix.atlas.{edition}'
title = f'Neuradix Atlas {edition.title()}'
binary = f'neuradix_atlas_{edition}'
checks = {
    'android/app/build.gradle.kts': [f'namespace = "{identity}"', f'applicationId = "{identity}"'],
    'android/app/src/main/AndroidManifest.xml': [f'android:label="{title}"'],
    f'android/app/src/main/kotlin/com/neuradix/atlas/{edition}/MainActivity.kt': [f'package {identity}'],
    'ios/Runner/Info.plist': [f'<string>{title}</string>'],
    'ios/Runner.xcodeproj/project.pbxproj': [f'PRODUCT_BUNDLE_IDENTIFIER = {identity};'],
    'macos/Runner/Configs/AppInfo.xcconfig': [f'PRODUCT_BUNDLE_IDENTIFIER = {identity}', f'PRODUCT_NAME = {title}'],
    'macos/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme': [f'BuildableName = "{title}.app"'],
    'windows/CMakeLists.txt': [f'set(BINARY_NAME "{binary}")'],
    'windows/runner/Runner.rc': [f'"OriginalFilename", "{binary}.exe"', f'"ProductName", "{title}"'],
    'windows/runner/main.cpp': [f'L"{title}"'],
    '.github/workflows/release-build.yml': [f'$out/{binary}.exe'],
}
failures=[]
for relative, expected in checks.items():
    p=root/relative
    content=p.read_text() if p.exists() else ''
    for value in expected:
        if value not in content:
            failures.append(f'{relative}: missing {value}')
if failures:
    raise SystemExit('\n'.join(failures))
print(f'Edition identity check passed: {title} ({identity}), {len(checks)} files.')
