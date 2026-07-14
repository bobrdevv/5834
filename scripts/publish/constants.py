"""Single source of truth for cross-module constants."""

# ── Google Sheets ────────────────────────────────────────────────────
# GSHEET_ID = "1bLUv9ONi7KrAOpbWur7U8KcrbydPXs3zxZkz-B_4CzE"
GSHEET_ID = "1gZ7vVnb8eRCFHBEL49SFrKOOqCtZmGzarVLrJPat638"
SHEET_TEMPLATE_TAB = "Template"

# Rows 2-37 are locales (row 2 = en-US). Columns:
# A=locale B=name C=subtitle D=description E=keywords
# F=release_notes (unused) G=promotional_text (unused) H=privacy_url I=support_url
SHEET_LOCALE_ROW_FIRST = 2
SHEET_LOCALE_ROW_LAST = 37
SHEET_FIELD_COLUMNS = {"name": 2, "subtitle": 3, "description": 4, "keywords": 5}

# ── Jira ─────────────────────────────────────────────────────────────
# Mirrors the proven-working form; Kross-Apps needs quoting (hyphen), IOSOR must not.
JIRA_JQL_PROJECTS = 'project = "Kross-Apps" OR project = IOSOR'
RELATED_ACCOUNT_LINK = "related account"
IF_PROJECT_KEY_PREFIX = "IF-"
DES_PROJECT_KEY_PREFIX = "DES-"
IOS_WHITE_DESIGN_SUMMARY = "IOS White Design"
IOS_ISSUE_TYPE = "IOS"

# ── Git ──────────────────────────────────────────────────────────────
RELEASE_BRANCH = "ios_release"
COMMIT_MESSAGE = "Release"

# ── Codemagic ────────────────────────────────────────────────────────
RELEASE_WORKFLOW_ID = "ios-workflow"
METADATA_WORKFLOW_ID = "upload_ios_metadata"
CM_ENV_GROUP = "store_credentials"

# ── Metadata locales ─────────────────────────────────────────────────
# The app's App Store primary language. Used in primary-only uploads and as
# the locale the Codemagic validation requires. Hardcoded by design — change
# it here when an app's primary language differs.
METADATA_PRIMARY_LOCALE = "en-GB"

# ── iOS export options (ios/export_options.plist) ────────────────────
# Consumed by `flutter build ipa --export-options-plist=ios/export_options.plist`.
# NOTE: these values describe the committed local-dev fallback only. On Codemagic
# the `ios-workflow` regenerates the file with MANUAL signing via
# `xcode-project use-profiles` (CI has no Xcode account, so automatic signing
# fails). For local builds, signing is `automatic` and the Apple Team ID is read
# from the project's DEVELOPMENT_TEAM (set per-app by set_bundle_and_team).
IOS_EXPORT_OPTIONS_PLIST = "ios/export_options.plist"
IOS_EXPORT_METHOD = "app-store"          # App Store Connect distribution
IOS_EXPORT_SIGNING_STYLE = "automatic"   # team inferred from project DEVELOPMENT_TEAM
IOS_EXPORT_DESTINATION = "export"
IOS_EXPORT_UPLOAD_SYMBOLS = True
IOS_EXPORT_UPLOAD_BITCODE = False
IOS_EXPORT_COMPILE_BITCODE = False
IOS_EXPORT_STRIP_SWIFT_SYMBOLS = True
IOS_EXPORT_MANAGE_APP_VERSION = False    # don't let Xcode override --build-number

# ── App Store per-locale character limits ────────────────────────────
APPSTORE_LIMITS = {
    "name": 30,
    "subtitle": 30,
    "keywords": 100,
    "description": 4000,
}

# Metadata-fix rule: if <=N locales are oversized for a field, patch those locales
# individually; if more, shorten the English copy and let re-translation happen.
LOCALE_FIX_THRESHOLD = 3

# Max iterations of the check-and-fix loop (shortening English, re-waiting).
METADATA_FIX_MAX_ITERATIONS = 3
