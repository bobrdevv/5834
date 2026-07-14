import io
import zipfile
from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parents[2]
MASTER_DIR = PROJECT_ROOT / "fastlane" / "screenshots" / "_master"
IMAGE_EXTS = {".png", ".jpg", ".jpeg"}
MAX_IMAGES = 10


def check_screenshots(jc=None, ticket=None) -> list:
    MASTER_DIR.mkdir(parents=True, exist_ok=True)
    tried_jira = False
    while True:
        images = [
            f for f in sorted(MASTER_DIR.iterdir())
            if f.is_file() and f.suffix.lower() in IMAGE_EXTS
        ]
        if not images:
            if not tried_jira and jc is not None and ticket is not None:
                tried_jira = True
                _try_fetch_from_jira(jc, ticket)
                continue
            print(f"No images found in {MASTER_DIR}")
            print("Drop up to 10 images (banner + screenshots) there, then press Enter.")
            input()
            continue
        if len(images) > MAX_IMAGES:
            raise SystemExit(
                f"Too many images ({len(images)}) in {MASTER_DIR}; max is {MAX_IMAGES}"
            )
        print(f"Found {len(images)} image(s) in {MASTER_DIR}:")
        for img in images:
            print(f"  - {img.name}")
        return images


def _try_fetch_from_jira(jc, ticket) -> bool:
    parent_key = getattr(ticket, "parent_key", "") or ""
    if not parent_key:
        print(f"  [warn] {ticket.key} has no parent ticket — skipping auto-fetch.")
        return False
    print(f"  Looking for design zip via parent {parent_key}...")
    result = jc.fetch_design_zip(parent_key)
    if not result:
        return False
    des_key, zip_bytes, filename = result
    print(f"  ✓ Got {filename} ({len(zip_bytes)} bytes) from {des_key}")
    try:
        written = _extract_images(zip_bytes, MASTER_DIR)
    except Exception as e:
        print(f"  [warn] Could not extract {filename}: {e}")
        return False
    if not written:
        print(f"  [warn] No usable images in {filename}")
        return False
    print(f"  ✓ Extracted {len(written)} image(s) from {filename}")
    return True


def _extract_images(zip_bytes: bytes, out_dir: Path) -> list:
    out_dir.mkdir(parents=True, exist_ok=True)
    written = []
    with zipfile.ZipFile(io.BytesIO(zip_bytes)) as zf:
        for name in sorted(zf.namelist()):
            if name.endswith("/"):
                continue
            basename = Path(name).name
            if not basename:
                continue
            if Path(basename).suffix.lower() not in IMAGE_EXTS:
                continue
            if "icon" in basename.lower():
                continue
            dest = _unique_path(out_dir / basename, written)
            with zf.open(name) as src, open(dest, "wb") as dst:
                dst.write(src.read())
            written.append(dest)
    return written


def _unique_path(path: Path, already_written: list) -> Path:
    if path not in already_written and not path.exists():
        return path
    stem, suffix = path.stem, path.suffix
    i = 1
    while True:
        candidate = path.with_name(f"{stem}_{i}{suffix}")
        if candidate not in already_written and not candidate.exists():
            return candidate
        i += 1
