#!/usr/bin/env python3
"""Refresh macos/preferences and macos/rime from this Mac.

Run this on the machine whose settings should be the baseline:

    python3 macos/export-preferences.py

The apply script imports those files on Darwin. It does not export.
Clipboard history, tokens, bookmarks, and home-directory paths stay out.
"""

import plistlib
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PREFS = ROOT / "preferences"
RIME = ROOT / "rime"
HOME = Path.home()

ATOLL_DROP = {
    "ClipboardHistory",
    "ClipboardPinnedItems",
    "SULastCheckTime",
    "SUUpdateGroupIdentifier",
    "SUHasLaunchedBefore",
    "colorPickerPanelPositionX",
    "colorPickerPanelPositionY",
    "clipboardPanelPositionX",
    "clipboardPanelPositionY",
    "localSendSelectedDeviceID",
}
SNAPZY_DROP = {
    "diagnostics.sessionActive",
    "screenshot.lastAreaRect",
    "exportLocation.bookmark",
    "configuration.lastAppliedSignature",
    "seenFeatureCampaigns",
    "legacyLicenseCleanupCompleted",
    "migration.sandboxOff.completed",
    "sponsorPromptSeen",
}
IINA_KEEP = (
    "enableToneMappingTargetPeakOverride",
    "PluginEnabled.io.iina.user-script",
    "PluginEnabled.io.iina.opensub",
    "PluginEnabled.io.iina.ytdl",
    "PluginOrder",
    "softVolume",
    "controlBarPositionVertical",
    "controlBarPositionHorizontal",
)
BLE_KEEP = ("passiveMode", "launchAtLogin", "wakeOnProximity", "lockRSSI")
TRANSMISSION_KEEP = ("BindPort", "UploadLimit", "DownloadLimit", "SpeedLimit")
LOCALSEND_KEEP = (
    "flutter.ls_https",
    "flutter.ls_port",
    "flutter.ls_color",
    "flutter.ls_quick_save",
    "flutter.ls_send_mode",
)
RIME_FILES = ("default.custom.yaml", "rome.custom.yaml", "squirrel.custom.yaml")

EXACT_FORBIDDEN = {
    "clipboardhistory",
    "clipboardpinneditems",
    "nsosplastrootdirectory",
}
SUBSTRING_FORBIDDEN = ("token", "password", "secret", "credential", "bookmark", "privatekey")
BLOB_FORBIDDEN = (
    b"PRIVATE KEY",
    b"BEGIN CERTIFICATE",
    b"ghp_",
    b"github_pat_",
    b"apiKey",
    b"api_key",
    b"access_token",
    b"refresh_token",
)


def export_domain(domain):
    proc = subprocess.run(
        ["defaults", "export", domain, "-"],
        check=True,
        capture_output=True,
    )
    data = plistlib.loads(proc.stdout)
    if not isinstance(data, dict):
        raise SystemExit(f"{domain} preferences are not a dictionary")
    return data


def rewrite_home(value):
    home = str(HOME)
    if isinstance(value, str) and (value == home or value.startswith(home + "/")):
        return "__HOME__" + value[len(home) :]
    if isinstance(value, list):
        return [rewrite_home(item) for item in value]
    if isinstance(value, dict):
        return {key: rewrite_home(item) for key, item in value.items()}
    return value


def drop_machine_state(data, extra_drop):
    kept = {}
    for key, value in data.items():
        if key.startswith("NS") or key.startswith("SK"):
            continue
        if key in extra_drop:
            continue
        kept[key] = rewrite_home(value)
    return kept


def keep(data, keys):
    missing = [key for key in keys if key not in data]
    if missing:
        raise SystemExit("missing preference keys: " + ", ".join(missing))
    return {key: rewrite_home(data[key]) for key in keys}


def assert_safe(domain, data):
    blob = plistlib.dumps(data, fmt=plistlib.FMT_XML, sort_keys=True)
    for key in data:
        folded = key.lower().replace("_", "").replace("-", "").replace(".", "")
        if folded in EXACT_FORBIDDEN or any(bad in key.lower() for bad in SUBSTRING_FORBIDDEN):
            raise SystemExit(f"refusing key {domain} {key}")
    lowered = blob.lower()
    for bad in BLOB_FORBIDDEN:
        if bad.lower() in lowered:
            raise SystemExit(f"refusing secret-like content in {domain}")
    if b"/Users/" in blob or b"/home/" in blob:
        raise SystemExit(f"absolute home path left in {domain}")
    return blob


def write_plist(domain, data):
    blob = assert_safe(domain, data)
    PREFS.mkdir(parents=True, exist_ok=True)
    path = PREFS / f"{domain}.plist"
    path.write_bytes(blob)
    print(f"{path.name}: {len(data)} keys")


def main():
    write_plist("com.abueammar.tinycast", drop_machine_state(export_domain("com.abueammar.tinycast"), set()))
    write_plist(
        "com.Ebullioscopic.Atoll",
        drop_machine_state(export_domain("com.Ebullioscopic.Atoll"), ATOLL_DROP),
    )
    write_plist("com.colliderli.iina", keep(export_domain("com.colliderli.iina"), IINA_KEEP))
    write_plist(
        "com.trongduong.snapzy",
        drop_machine_state(export_domain("com.trongduong.snapzy"), SNAPZY_DROP),
    )
    write_plist("jp.sone.BLEUnlock", keep(export_domain("jp.sone.BLEUnlock"), BLE_KEEP))
    write_plist("org.m0k.transmission", keep(export_domain("org.m0k.transmission"), TRANSMISSION_KEEP))
    write_plist(
        "org.localsend.localsendApp",
        keep(export_domain("org.localsend.localsendApp"), LOCALSEND_KEEP),
    )

    RIME.mkdir(parents=True, exist_ok=True)
    live = HOME / "Library" / "Rime"
    for name in RIME_FILES:
        src = live / name
        if not src.is_file():
            raise SystemExit(f"missing {src}")
        dest = RIME / name
        dest.write_bytes(src.read_bytes())
        print(f"rime {name}")


if __name__ == "__main__":
    main()
