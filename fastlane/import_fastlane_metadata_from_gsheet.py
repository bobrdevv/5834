#!/usr/bin/env python3
from __future__ import annotations

import csv
import io
import os
import re
from pathlib import Path
from urllib.parse import quote

import requests


# App Store Connect rejects decorative line/box characters in text fields
# (e.g. "Description can't contain the following character(s): ─").
# These ranges cover the symbols an LLM tends to emit as separators/rules:
#   U+2500–U+257F  Box Drawing      (─ │ ┌ ┐ └ ┘ ├ ┤ ┬ ┴ ┼ …)
#   U+2580–U+259F  Block Elements   (█ ▓ ▒ ░ ▀ ▄ …)
#   U+2190–U+21FF  Arrows           (→ ← ↑ ↓ ⇒ …)
#   U+25A0–U+25FF  Geometric Shapes (■ □ ▪ ● ○ ◆ …)
_FORBIDDEN_CHARS = re.compile(r"[←-⇿─-╿▀-▟■-◿]")


def sanitize_text(value: str) -> str:
    """Strip decorative characters App Store Connect rejects, and tidy whitespace."""
    if not value:
        return value
    cleaned = _FORBIDDEN_CHARS.sub("", value)
    # Drop trailing spaces a removed separator may leave, and collapse the
    # blank lines that a removed horizontal rule turns into.
    cleaned = re.sub(r"[ \t]+(\n|$)", r"\1", cleaned)
    cleaned = re.sub(r"\n{3,}", "\n\n", cleaned)
    return cleaned


FIELD_TO_FILENAME = {
    "name": "name.txt",
    "subtitle": "subtitle.txt",
    "description": "description.txt",
    "keywords": "keywords.txt",
    "release_notes": "release_notes.txt",
    "promotional_text": "promotional_text.txt",
    "privacy_url": "privacy_url.txt",
    "support_url": "support_url.txt",
    "marketing_url": "marketing_url.txt",
}


# def build_csv_url(sheet_id: str, sheet_name: str) -> str:
#     return (
#         f"https://docs.google.com/spreadsheets/d/{sheet_id}/gviz/tq"
#         f"?tqx=out:csv&sheet={quote(sheet_name)}"
#     )
def build_csv_url(sheet_id: str, sheet_name: str) -> str:
    return (
        f"https://docs.google.com/spreadsheets/d/{sheet_id}/gviz/tq"
        f"?tqx=out:csv&sheet={quote(sheet_name)}"
    )


def normalize(s: str) -> str:
    return s.strip().lower()


def write_file(path: Path, content: str) -> None:
    content = sanitize_text(content)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content.strip() + ("\n" if content.strip() else ""), encoding="utf-8")


def select_locale_mode(env) -> tuple[bool, str]:
    """Розібрати режим локалей із env-словника."""
    primary_only = env.get("METADATA_PRIMARY_ONLY") == "1"
    primary = env.get("METADATA_PRIMARY_LOCALE") or "en-GB"
    return primary_only, primary


def write_locales(rows, headers, metadata_dir, primary_only, primary) -> list:
    """Записати метадані по рядках; у primary-only лишити тільки основну локаль.

    Кидає SystemExit, якщо primary-only і основну локаль не знайдено серед рядків.
    """
    metadata_dir = Path(metadata_dir)
    written = []
    for row in rows:
        locale = (row.get(headers["locale"]) or "").strip()
        if not locale:
            continue
        if primary_only and locale != primary:
            continue
        locale_dir = metadata_dir / locale
        locale_dir.mkdir(parents=True, exist_ok=True)
        for field, filename in FIELD_TO_FILENAME.items():
            if field in headers:
                value = row.get(headers[field], "") or ""
                write_file(locale_dir / filename, value)
        written.append(locale)
    if primary_only and primary not in written:
        raise SystemExit(
            f"Primary locale '{primary}' not found among sheet rows; "
            f"nothing to upload. Check GSHEET_TAB and the locale column."
        )
    return written


def main() -> None:
    sheet_id = os.environ["GSHEET_ID"]
    sheet_name = os.environ["GSHEET_TAB"]
    metadata_dir = Path(os.environ.get("FASTLANE_METADATA_DIR", "fastlane/metadata")).resolve()

    primary_only, primary = select_locale_mode(os.environ)

    url = build_csv_url(sheet_id, sheet_name)
    print(f"Downloading metadata CSV from: {url}")
    print(f"Locale mode: {'primary-only (' + primary + ')' if primary_only else 'all'}")

    response = requests.get(url, timeout=60)
    response.raise_for_status()

    content = response.content.decode("utf-8-sig", errors="replace")
    reader = csv.DictReader(io.StringIO(content))
    if not reader.fieldnames:
        raise RuntimeError("CSV has no headers")

    headers = {normalize(h): h for h in reader.fieldnames}
    if "locale" not in headers:
        raise RuntimeError(f"CSV must contain 'locale' column. Found: {reader.fieldnames}")

    written = write_locales(reader, headers, metadata_dir, primary_only, primary)

    print(f"Done. Processed {len(written)} locale rows: {', '.join(written)}")
    print(f"Metadata directory: {metadata_dir}")


if __name__ == "__main__":
    main()
