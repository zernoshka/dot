#!/usr/bin/env bash

set -euo pipefail

python3 <<'PY'
import plistlib
import subprocess

remove_labels = {
    "Launchpad",
    "Maps",
    "Photos",
    "FaceTime",
    "Contacts",
    "Freeform",
    "TV",
    "Music",
    "Keynote",
    "Numbers",
    "Pages",
    "App Store",
}

domain = "com.apple.dock"

result = subprocess.run(
    ["defaults", "export", domain, "-"],
    check=True,
    capture_output=True,
)

dock = plistlib.loads(result.stdout)

apps = dock.get("persistent-apps", [])

filtered = [
    app for app in apps
    if app.get("tile-data", {}).get("file-label") not in remove_labels
]

if len(filtered) != len(apps):
    dock["persistent-apps"] = filtered

    subprocess.run(
        ["defaults", "import", domain, "-"],
        input=plistlib.dumps(dock),
        check=True,
    )

    subprocess.run(["killall", "Dock"], check=False)

print("Dock configuration updated.")
PY
