#!/usr/bin/env python3
"""Upgrade a complete SDK delivery while retaining this app's configuration/assets.

The previous encrypted delivery is backed up outside the repository. No private
configuration is printed or left in a plaintext directory after packaging.
"""
import argparse
import copy
import json
import shutil
import tempfile
from pathlib import Path

import wevv_room_bundle as bundle
from wevv_swift_source import SUPPORT_SOURCES


CUSTOM_ASSETS = (
    "assets/common/app-loading-still.svg",
    "assets/common/app-loading.svg",
    "assets/common/diamond.png",
    "assets/diamonds/wallet@2x.png",
)



def customize_check_in_icons(index):
    text = index.decode("utf-8")
    marker = "defineComponent({__name:`ProfileCheckInDialog`"
    bundle.require(text.count(marker) == 1, "Missing or duplicate check-in dialog")
    start = text.index(marker)
    end = text.find("defineComponent(", start + len(marker))
    bundle.require(end > start, "Missing check-in dialog boundary")
    dialog = text[start:end]
    for source, replacement in (
        ("height:70,src:_.iconUrl,width:70", "height:70,src:_.type===1?unref(ue):_.iconUrl,width:70"),
        ("height:32,src:S.iconUrl,width:32", "height:32,src:S.type===1?unref(ue):S.iconUrl,width:32"),
    ):
        bundle.require(dialog.count(source) + dialog.count(replacement) == 1,
                       "Check-in reward image binding changed; review SDK before applying customization")
        dialog = dialog.replace(source, replacement)
    bundle.require("ue=publicAsset(`common/diamond.png`)" in dialog,
                   "Check-in diamond asset binding changed")
    return (text[:start] + dialog + text[end:]).encode("utf-8")


def merge_config(current, incoming):
    result = copy.deepcopy(incoming)
    for key, value in current.items():
        if isinstance(value, dict) and isinstance(result.get(key), dict):
            result[key] = merge_config(value, result[key])
        else:
            result[key] = copy.deepcopy(value)
    return result


def upgrade(dist, resources, backup):
    output = resources / "vanillaBeanIcingDonut.data"
    manifest = output.with_suffix(".manifest.data")
    current, metadata = bundle.verify(output, manifest, bundle.host_version())
    bundle.require(not backup.resolve().is_relative_to(bundle.ROOT), "Backup must be outside the repository")
    bundle.require(not backup.exists(), "Use a new backup directory")
    backup.mkdir(parents=True, mode=0o700)
    for path in (output, manifest, output.with_name(output.stem + "Network.data")):
        shutil.copy2(path, backup / path.name)

    with tempfile.TemporaryDirectory(prefix="wevv-sdk-upgrade-") as temporary:
        root = Path(temporary)
        profile = root / "native-profile.js"
        # pack() strips these host-only fields from the shipping H5 Profile and
        # stores them in the encrypted native manifest. Never default to test.
        profile.write_bytes(bundle.update_config(current["config/opi-profile.js"], "OPI_PROFILE",
                            lambda value: value["services"].update(metadata["nativeRouting"])))
        # Validate every incoming managed hash BEFORE restoring custom assets.
        clean_delivery = root / "incoming"
        shutil.copytree(dist, clean_delivery, symlinks=True, ignore=shutil.ignore_patterns(".DS_Store"))
        incoming, _ = bundle.source_files(clean_delivery, profile, bundle.host_version())
        incoming_app = bundle.config_json(incoming["config/app-config.js"], "APP_CONFIG")[0]
        previous_app = bundle.config_json(current["config/app-config.js"], "APP_CONFIG")[0]
        merged = merge_config(previous_app, incoming_app)
        incoming["config/app-config.js"] = bundle.update_config(
            incoming["config/app-config.js"], "APP_CONFIG", lambda value: value.update(merged))
        bundle.require(merged["schemaVersion"] == 18 and
                       merged["host"].get("nativeAppVersionGlobal"), "Missing SDK version injection configuration")
        routes = bundle.config_json(incoming["config/page-routes.js"], "PAGE_ROUTES")[0]
        bundle.require(routes["schemaVersion"] == 1 and
                       all(key == value for key, value in routes["routes"].items()),
                       "Native routes currently require the default page mappings")
        for name in CUSTOM_ASSETS:
            bundle.require(name in incoming and name in current, "Missing customized asset")
            incoming[name] = current[name]
        incoming["index.html"] = customize_check_in_icons(incoming["index.html"])
        delivery = bundle.strict_json(incoming["webapp-manifest.json"])
        # Retain the new manifest's editable/managed classification, recomputing
        # all managed hashes from the final files (index.html is editable).
        delivery["managedFiles"] = [dict(record, bytes=len(incoming[record["file"]]),
                                          sha256=bundle.sha256(incoming[record["file"]]))
                                    for record in delivery["managedFiles"]]
        incoming["webapp-manifest.json"] = (json.dumps(delivery, ensure_ascii=False, indent=2) + "\n").encode()
        staged = root / "dist"
        for name, content in incoming.items():
            path = staged / bundle.safe_path(name)
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(content)
        candidate = root / output.name
        bundle.pack(staged, profile, candidate, metadata["opiProfileRevision"], bundle.host_version())
        restored, result = bundle.verify(candidate, candidate.with_suffix(".manifest.data"), bundle.host_version())
        bundle.require(restored == incoming, "Upgraded archive does not match merged delivery")
        bundle.require(restored["index.html"] == customize_check_in_icons((dist / "index.html").read_bytes()), "Unexpected incoming index change")
        bundle.require(restored["config/opi-profile.js"] == current["config/opi-profile.js"], "Production Profile changed")
        bundle.require(result["nativeRouting"] == metadata["nativeRouting"], "Native routing changed")
        result["source"].update({
            "previousContentVersion": metadata["contentVersion"],
            "indexInputSha256": bundle.sha256(incoming["index.html"]),
            "preservedAssets": list(CUSTOM_ASSETS),
            "modifiedDeliveryFiles": sorted(name for name in incoming
                                            if incoming[name] != (dist / name).read_bytes()),
        })
        bundle.atomic_write(candidate.with_suffix(".manifest.data"), bundle.encode_manifest(result))
        bundle.verify(candidate, candidate.with_suffix(".manifest.data"), bundle.host_version())
        for path in (candidate, candidate.with_suffix(".manifest.data"),
                     candidate.with_name(candidate.stem + "Network.data")):
            bundle.atomic_write(resources / path.name, path.read_bytes())
    print(f"PASS: upgraded {result['fileCount']} files; retained production configuration and {len(CUSTOM_ASSETS)} customized assets")
    print(f"Backup: {backup}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dist", type=Path, required=True)
    parser.add_argument("--resources", type=Path, default=SUPPORT_SOURCES)
    parser.add_argument("--backup", type=Path, required=True)
    args = parser.parse_args()
    upgrade(args.dist, args.resources, args.backup)
