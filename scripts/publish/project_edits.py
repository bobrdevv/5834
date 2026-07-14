import random
import re
from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parents[2]

REVIEW_NOTES_POOL = [
    "No special review instructions.",
    "No additional information needed for review.",
    "The app does not require login or special setup.",
    "No account or credentials needed to test the app.",
    "All features are accessible on first launch - no setup required.",
    "App is fully functional on launch; no login or sign-up needed.",
    "Nothing special is required to review the app.",
    "App does not require any special access or configuration to be reviewed.",
]


def set_bundle_and_team(bundle: str, team_id: str):
    pbx = PROJECT_ROOT / "ios" / "Runner.xcodeproj" / "project.pbxproj"
    text = pbx.read_text(encoding="utf-8")

    text, bn_main = re.subn(
        r"PRODUCT_BUNDLE_IDENTIFIER = [^;]+(?<!\.RunnerTests);",
        f"PRODUCT_BUNDLE_IDENTIFIER = {bundle};",
        text,
    )
    text, bn_test = re.subn(
        r"PRODUCT_BUNDLE_IDENTIFIER = [^;]+\.RunnerTests;",
        f"PRODUCT_BUNDLE_IDENTIFIER = {bundle}.RunnerTests;",
        text,
    )
    text, tn = re.subn(
        r"DEVELOPMENT_TEAM = [^;]+;",
        f"DEVELOPMENT_TEAM = {team_id};",
        text,
    )
    if bn_main == 0:
        raise SystemExit(f"No main PRODUCT_BUNDLE_IDENTIFIER line found in {pbx}")
    if tn == 0:
        raise SystemExit(f"No DEVELOPMENT_TEAM line found in {pbx}")
    pbx.write_text(text, encoding="utf-8")


def set_codemagic_bundle_id(bundle: str):
    """Update the literal `IOS_BUNDLE_ID:` value in codemagic.yaml.

    The `upload_ios_metadata` workflow declares `IOS_BUNDLE_ID: <literal>` under
    `vars:`, which overrides any value coming from the env-var group. Keep the
    two in sync by editing the literal each run.
    """
    path = PROJECT_ROOT / "codemagic.yaml"
    text = path.read_text(encoding="utf-8")
    new_text, n = re.subn(
        r"^(\s*IOS_BUNDLE_ID:\s*)\S+(.*)$",
        lambda m: f"{m.group(1)}{bundle}{m.group(2)}",
        text,
        count=1,
        flags=re.M,
    )
    if n == 0:
        raise SystemExit(f"`IOS_BUNDLE_ID:` literal not found in {path}")
    path.write_text(new_text, encoding="utf-8")


def set_copyright(name: str):
    """Write the App Store copyright holder into fastlane/metadata/copyright.txt.

    `fastlane deliver` uploads this file verbatim as the Copyright field. The
    value is the app's App Store account holder (Jira 'AppStore Account Name'),
    so it tracks the developer per app instead of a stale template value.
    """
    name = (name or "").strip()
    if not name:
        raise SystemExit("set_copyright() requires a non-empty name")
    path = PROJECT_ROOT / "fastlane" / "metadata" / "copyright.txt"
    path.write_text(name, encoding="utf-8")


def set_fastfile_review_info(first: str, last: str, email: str, phone: str):
    path = PROJECT_ROOT / "fastlane" / "Fastfile"
    text = path.read_text(encoding="utf-8")
    notes = random.choice(REVIEW_NOTES_POOL)
    new_block = (
        "app_review_information: {\n"
        f'        first_name: "{first}",\n'
        f'        last_name: "{last}",\n'
        f'        phone_number: "{phone}",\n'
        f'        email_address: "{email}",\n'
        f'        notes: "{notes}"\n'
        "      }"
    )
    new_text, n = re.subn(
        r"app_review_information:\s*\{[^}]*\}",
        lambda _m: new_block,
        text,
        count=1,
        flags=re.S,
    )
    if n == 0:
        raise SystemExit(f"app_review_information block not found in {path}")
    path.write_text(new_text, encoding="utf-8")


def get_codemagic_app_store_connect() -> str:
    """Read the App Store Connect integration name from codemagic.yaml.

    This is the Codemagic Apple Developer Portal integration (App Store Connect
    API key name) under `integrations: app_store_connect:` — the same value the
    export options plist needs. `[ \\t]+` keeps the match on that one line so the
    block-mapping `app_store_connect:` under `publishing:` (which has no inline
    value) is never picked up by mistake.
    """
    path = PROJECT_ROOT / "codemagic.yaml"
    text = path.read_text(encoding="utf-8")
    m = re.search(r"^\s*app_store_connect:[ \t]+(\S+)", text, flags=re.M)
    if not m:
        raise SystemExit(
            f"`app_store_connect: <name>` not found in {path}; set the integration "
            f"name there first."
        )
    return m.group(1)


def set_export_options_plist(bundle: str, team_id: str, integration_name: str):
    """Fill the three per-app values in ios/export_options.plist.

    teamID and the provisioningProfiles bundle-id key come from Jira; the
    provisioning value (annotated 'Integration Developer Key') mirrors the
    Codemagic `app_store_connect` integration name so the two stay in sync.
    """
    for label, value in (("bundle", bundle), ("team_id", team_id),
                         ("integration_name", integration_name)):
        if not (value or "").strip():
            raise SystemExit(f"set_export_options_plist() requires a non-empty {label}")

    path = PROJECT_ROOT / "ios" / "export_options.plist"
    text = path.read_text(encoding="utf-8")

    text, n_team = re.subn(
        r"(<key>teamID</key>\s*<string>)[^<]*(</string>)",
        rf"\g<1>{team_id}\g<2>",
        text,
    )
    text, n_bundle = re.subn(
        r"(<key>provisioningProfiles</key>\s*<dict>\s*<key>)[^<]*(</key>)",
        rf"\g<1>{bundle}\g<2>",
        text,
    )
    text, n_key = re.subn(
        r"<string>[^<]*</string>(\s*<!-- Integration Developer Key-->)",
        rf"<string>{integration_name}</string>\g<1>",
        text,
    )
    if n_team == 0:
        raise SystemExit(f"<key>teamID</key> string not found in {path}")
    if n_bundle == 0:
        raise SystemExit(f"provisioningProfiles bundle-id key not found in {path}")
    if n_key == 0:
        raise SystemExit(f"'Integration Developer Key' string not found in {path}")
    path.write_text(text, encoding="utf-8")
