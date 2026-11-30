#!/usr/bin/env python3
"""
PixelLab (.plp / .plab) Reverse-Engineered Inspector & Safe Extractor CLI
=========================================================================
Decodes PixelLab project archives (.plp) and preset/style bundles (data.plab)
using the reverse-engineered `appStateConstants` key mapping and ARGB color
conversion rules from PixelLab v2.2.0.

Usage:
  python3 tools/plp_inspector.py presets
  python3 tools/plp_inspector.py inspect decompiled/assets/presets/5.threed/data.plab
  python3 tools/plp_inspector.py inspect path/to/project.plp --raw-keys
  python3 tools/plp_inspector.py extract path/to/project.plp -o output_dir/
"""

from __future__ import annotations

import argparse
import json
import sys
import zipfile
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parent.parent
SCHEMA_PATH = ROOT / "analysis" / "plab_schema_keys.json"
ASSETS_DIR = ROOT / "decompiled" / "assets"

COLOR_KEY_HINTS = ("color", "gradientstart", "gradientend", "gradient_start", "gradient_end")


def load_key_map() -> tuple[dict[str, str], dict[str, str]]:
    if SCHEMA_PATH.exists():
        data = json.loads(SCHEMA_PATH.read_text(encoding="utf-8"))
        return data.get("json_key_to_constant", {}), data.get(
            "short_encoded_keys_map", {}
        )
    return {}, {}


def int_to_argb_hex(val: int) -> str:
    """Convert signed 32-bit Android Color int to #AARRGGBB hex string."""
    unsigned = val & 0xFFFFFFFF
    return f"#{unsigned:08X}"


def annotate_bundle(
    obj: Any,
    key_to_const: dict[str, str],
    short_keys: dict[str, str],
    translate_all: bool = False,
) -> Any:
    if isinstance(obj, dict):
        result = {}
        for k, v in obj.items():
            const_name = key_to_const.get(k)
            if translate_all and const_name:
                display_key = f"{k} ({const_name})"
            elif k in short_keys:
                display_key = f"{k} [{short_keys[k]}]"
            else:
                display_key = k

            annotated_val = annotate_bundle(v, key_to_const, short_keys, translate_all)
            if isinstance(v, int) and not isinstance(v, bool):
                check_name = (const_name or k).lower()
                if any(h in check_name for h in COLOR_KEY_HINTS):
                    annotated_val = f"{v} ({int_to_argb_hex(v)})"
            result[display_key] = annotated_val
        return result
    if isinstance(obj, list):
        return [
            annotate_bundle(item, key_to_const, short_keys, translate_all)
            for item in obj
        ]
    return obj


def read_plab_or_plp(target: Path) -> tuple[dict[str, Any], list[str]]:
    """Return parsed JSON data.plab and list of archive entries (if .plp ZIP)."""
    if zipfile.is_zipfile(target):
        with zipfile.ZipFile(target, "r") as zf:
            entries = zf.namelist()
            plab_candidates = [
                n for n in entries if n == "data.plab" or n.endswith("/data.plab")
            ]
            if not plab_candidates:
                raise ValueError(f"No data.plab found inside archive {target}")
            raw_json = zf.read(plab_candidates[0]).decode("utf-8")
            return json.loads(raw_json), entries
    raw_json = target.read_text(encoding="utf-8")
    return json.loads(raw_json), []


def safe_extract_plp(plp_path: Path, out_dir: Path) -> list[Path]:
    """
    Safely extract a .plp archive while preventing CWE-22 Zip Slip path traversal
    (fixing the missing canonical path check in PixelLab's commonFuncs.unzipFile).
    """
    out_dir = out_dir.resolve()
    out_dir.mkdir(parents=True, exist_ok=True)
    extracted: list[Path] = []

    with zipfile.ZipFile(plp_path, "r") as zf:
        for member in zf.infolist():
            dest = (out_dir / member.filename).resolve()
            if dest != out_dir and out_dir not in dest.parents:
                raise SecurityError(
                    f"Blocked Zip Slip traversal entry in .plp archive: {member.filename!r}"
                )
            if member.is_dir():
                dest.mkdir(parents=True, exist_ok=True)
            else:
                dest.parent.mkdir(parents=True, exist_ok=True)
                with zf.open(member, "r") as src, open(dest, "wb") as dst:
                    dst.write(src.read())
                extracted.append(dest)
    return extracted


class SecurityError(RuntimeError):
    pass


def summarize_project(data: dict[str, Any]) -> dict[str, Any]:
    objects_ids = data.get("objectsIds", [])
    objects_bundle = data.get("objectsBundle", {})
    layers = []
    for oid in objects_ids:
        ob = objects_bundle.get(oid, {})
        if oid.startswith("text"):
            layers.append(
                {
                    "id": oid,
                    "type": "TextComponent",
                    "text": ob.get("textTextString"),
                    "size": ob.get("textTextSize"),
                    "3d_enabled": ob.get("textThreeDEnabled", False),
                    "emboss_enabled": ob.get("textEmbossEnabled", False),
                    "curve": ob.get("textTextCurve", 0),
                }
            )
        else:
            layers.append(
                {
                    "id": oid,
                    "type": "ShapeComponent",
                    "shape_type": ob.get("shapeImageShapeType"),
                    "3d_enabled": ob.get("shapeThreeDEnabled", False),
                    "emboss_enabled": ob.get("shapeEmbossEnabled", False),
                }
            )
    return {
        "bgType": data.get("bgType"),
        "dimensions": {
            "bgWidth": data.get("bgWidth"),
            "bgHeight": data.get("bgHeight"),
            "bgActualWidth": data.get("bgActualWidth"),
            "bgActualHeight": data.get("bgActualHeight"),
        },
        "layer_count": len(objects_ids),
        "layers": layers,
    }


def cmd_presets(_args: argparse.Namespace) -> int:
    presets_dir = ASSETS_DIR / "presets"
    styles_dir = ASSETS_DIR / "textstyles"

    print("=== Built-in PixelLab Presets (decompiled/assets/presets) ===")
    for pdir in sorted(presets_dir.iterdir()):
        plab = pdir / "data.plab"
        if plab.exists():
            data = json.loads(plab.read_text(encoding="utf-8"))
            summary = summarize_project(data)
            texts = [
                repr(l["text"]) for l in summary["layers"] if l["type"] == "TextComponent"
            ]
            print(
                f"  - {pdir.name:15s} | bgType={summary['bgType']} | "
                f"layers={summary['layer_count']} | texts={', '.join(texts) or '(none)'}"
            )

    print("\n=== Built-in Text Styles (decompiled/assets/textstyles) ===")
    for sdir in sorted(styles_dir.iterdir()):
        plab = sdir / "data.plab"
        if plab.exists():
            data = json.loads(plab.read_text(encoding="utf-8"))
            font_info = data.get("textTextFont", {})
            first_font = next(iter(font_info.values()), {}).get(
                "textsIntervalsFont", "default"
            )
            print(
                f"  - style {sdir.name:6s} | 3D={bool(data.get('textThreeDDepth', 0))} "
                f"| emboss={data.get('textEmbossEnabled', False)} | font={first_font}"
            )
    return 0


def cmd_inspect(args: argparse.Namespace) -> int:
    target = Path(args.path)
    if not target.exists():
        print(f"Error: file not found: {target}", file=sys.stderr)
        return 1

    key_to_const, short_keys = load_key_map()
    data, archive_entries = read_plab_or_plp(target)

    output: dict[str, Any] = {
        "file": str(target),
        "is_plp_zip": bool(archive_entries),
    }
    if archive_entries:
        output["archive_entries"] = archive_entries

    if "objectsIds" in data or "bgType" in data:
        output["summary"] = summarize_project(data)

    if args.raw_keys:
        output["data"] = data
    else:
        output["decoded_data"] = annotate_bundle(
            data, key_to_const, short_keys, translate_all=args.all_keys
        )

    print(json.dumps(output, indent=2, ensure_ascii=False))
    return 0


def cmd_extract(args: argparse.Namespace) -> int:
    target = Path(args.path)
    out_dir = Path(args.output)
    files = safe_extract_plp(target, out_dir)
    print(f"Safely extracted {len(files)} files to {out_dir}:")
    for f in files:
        print(f"  - {f.relative_to(out_dir.resolve())}")
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="Inspect and safely extract PixelLab .plp / .plab files."
    )
    sub = parser.add_subparsers(dest="command", required=True)

    p_presets = sub.add_parser(
        "presets", help="List all built-in presets and text styles from decompiled APK"
    )
    p_presets.set_defaults(func=cmd_presets)

    p_inspect = sub.add_parser(
        "inspect", help="Inspect and decode a .plab JSON or .plp archive"
    )
    p_inspect.add_argument("path", help="Path to data.plab or .plp file")
    p_inspect.add_argument(
        "--raw-keys", action="store_true", help="Keep raw JSON without key/color decoding"
    )
    p_inspect.add_argument(
        "--all-keys",
        action="store_true",
        help="Annotate all 295 constants, not just obfuscated short keys",
    )
    p_inspect.set_defaults(func=cmd_inspect)

    p_extract = sub.add_parser(
        "extract", help="Safely extract a .plp archive with Zip Slip protection"
    )
    p_extract.add_argument("path", help="Path to .plp archive")
    p_extract.add_argument("-o", "--output", required=True, help="Destination directory")
    p_extract.set_defaults(func=cmd_extract)

    return parser


def main() -> int:
    parser = build_parser()
    args = parser.parse_args()
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())
