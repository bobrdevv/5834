#!/usr/bin/env python3
"""
Populate each locale directory with screenshots copied from _master/.
Run from the repo root or from fastlane/.

If screenshots in _master/ have inconsistent dimensions, the script detects
this, proposes the most common size as the target, and resizes all others
before copying. Requires Pillow only when a resize is needed:
    pip install Pillow
"""

import shutil
import sys
from collections import Counter
from pathlib import Path

# LOCALES = [
#     "en-US",
#     "ar-SA", "ca", "cs", "da", "de-DE", "el",
#     "en-AU", "en-CA", "en-GB",
#     "es-ES", "es-MX", "fi", "fr-CA", "fr-FR",
#     "hi", "hu", "id", "ja", "ko", "ms", "nl-NL",
#     "no", "pl", "pt-BR", "pt-PT", "ro", "ru",
#     "sk", "sv", "th", "tr", "uk", "vi",
#     "zh-Hans", "zh-Hant",
# ]
LOCALES = [
    "en-GB"
]

script_dir = Path(__file__).parent
screenshots_dir = script_dir / "screenshots"
source_dir = screenshots_dir / "_master"

if not source_dir.exists():
    raise SystemExit(f"Source directory not found: {source_dir}")

source_files = sorted(f for f in source_dir.iterdir() if f.is_file())
if not source_files:
    raise SystemExit(f"No files found in {source_dir}")


def _pil():
    try:
        from PIL import Image
        return Image
    except ImportError:
        raise SystemExit(
            "Pillow is required for size detection/resizing.\n"
            "Install it with:  pip install Pillow"
        )


def read_size(path: Path):
    Image = _pil()
    with Image.open(path) as img:
        return img.size  # (width, height)


size_map: dict[Path, tuple[int, int]] = {}
unreadable = []
for f in source_files:
    try:
        size_map[f] = read_size(f)
    except Exception as e:
        unreadable.append((f, e))

if unreadable:
    for f, e in unreadable:
        print(f"[warn]  Could not read dimensions of {f.name}: {e}")

size_counts = Counter(size_map.values())

target_size: tuple[int, int] | None = None

if len(size_counts) > 1:
    ranked = size_counts.most_common()

    print(f"\n⚠  Inconsistent screenshot sizes in _master/ ({len(ranked)} distinct sizes found):\n")
    for i, (size, count) in enumerate(ranked):
        label = "  ← suggested (most common)" if i == 0 else ""
        print(f"  [{i + 1}]  {size[0]}×{size[1]}  —  {count} file{'s' if count != 1 else ''}{label}")

    print()
    choice = input(
        f"Press Enter to use {ranked[0][0][0]}×{ranked[0][0][1]}, "
        f"or enter a number to choose a different size: "
    ).strip()

    if choice == "":
        target_size = ranked[0][0]
    else:
        try:
            idx = int(choice) - 1
            if not (0 <= idx < len(ranked)):
                raise ValueError
            target_size = ranked[idx][0]
        except ValueError:
            raise SystemExit("Invalid choice. Aborting.")

    resized_count = sum(c for s, c in ranked if s != target_size)
    print(f"\nTarget size: {target_size[0]}×{target_size[1]}  "
          f"({resized_count} file{'s' if resized_count != 1 else ''} will be resized)\n")

elif len(size_counts) == 1:
    only_size = next(iter(size_counts))
    print(f"All {len(source_files)} screenshots are {only_size[0]}×{only_size[1]} — no resize needed.\n")


def copy_file(src: Path, dst: Path) -> None:
    if target_size is None or size_map.get(src) == target_size:
        shutil.copy2(src, dst)
        return

    Image = _pil()
    LANCZOS = getattr(Image, "Resampling", Image).LANCZOS
    with Image.open(src) as img:
        resized = img.resize(target_size, LANCZOS)
        resized.save(dst)


for locale in LOCALES:
    target_dir = screenshots_dir / locale
    if target_dir.exists():
        print(f"[skip]  {locale}/ already exists — delete it first to overwrite")
        continue

    target_dir.mkdir(parents=True)
    for src in source_files:
        copy_file(src, target_dir / src.name)
    print(f"[done]  {locale}/ ({len(source_files)} files)")

print("\nAll done.")
