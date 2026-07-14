import json
from pathlib import Path

import anyio
from claude_agent_sdk import ClaudeAgentOptions, query

PROJECT_ROOT = Path(__file__).resolve().parents[2]

_MODEL = "claude-sonnet-4-6"

# `allowed_tools` is only an auto-approval list, NOT a whitelist — the SDK still
# runs the full Claude Code agent, which will otherwise reach for Bash (`find`,
# `grep`) and the Explore subagent and can read ANY path on the machine, not just
# this app. That is how metadata once leaked from an unrelated project on disk.
# `disallowed_tools` is a hard block: it confines generation to Read/Glob/Grep of
# the current project. `setting_sources=[]` stops the CLI loading any external
# CLAUDE.md / settings / memory as extra context.
_DISALLOWED_TOOLS = [
    "Bash", "Task", "Agent", "Edit", "Write", "NotebookEdit",
    "WebSearch", "WebFetch",
]

GENERATE_PROMPT_TEMPLATE = """Generate App Store metadata for the iOS app named "{app_name}".

This is a Flutter project that ships on both iOS and Android; the iOS App Store name
("{app_name}") is usually different from the Android app name. Treat "{app_name}" as
the authoritative product name for all generated copy and do NOT use the Android name
even if you encounter it while exploring.

Explore README, pubspec.yaml, lib/ (Dart sources), ios/Runner/ (iOS-specific config and
strings), and android/app/src/main/ to understand purpose, features, and theme — not
to pick a name.

IMPORTANT: the subtitle and keywords will be auto-translated into 35 languages.
Translated versions expand 30-60% in German/French/Russian and must also fit Apple's
30-char (subtitle) / 100-char (keywords) per-locale limits. Keep English MINIMAL.

Output ONLY a JSON object (no prose, no code fences):
{{
  "subtitle":    "2-3 WORDS ONLY, <=20 English chars, punchy hook",
  "description": "<=4000 chars, 2-4 paragraphs, engaging App Store copy",
  "keywords":    "exactly 4-5 SHORT single-word keywords, comma-separated, no spaces after commas, <=40 English chars total"
}}"""


FIELD_SHORTEN_HINTS = {
    "subtitle": (
        "HARD RULE: 2-3 words maximum. Use the shortest possible words. "
        "Translations add 30-60% length, so aim for very few short English words."
    ),
    "keywords": (
        "HARD RULE: exactly 4-5 short single-word keywords, comma-separated, "
        "no spaces after commas. Translations add 30-60% length, so pick the "
        "shortest synonym for each concept."
    ),
    "name": "",
    "description": "",
}


async def _complete_text(prompt: str, allowed_tools=()) -> str:
    options = ClaudeAgentOptions(
        cwd=str(PROJECT_ROOT),
        allowed_tools=list(allowed_tools),
        disallowed_tools=_DISALLOWED_TOOLS,
        setting_sources=[],
        permission_mode="default",
        model=_MODEL,
    )
    final_text = ""
    async for msg in query(prompt=prompt, options=options):
        for block in getattr(msg, "content", []) or []:
            text = getattr(block, "text", None)
            if text:
                final_text = text
    return final_text


def _strip_wrap(s: str) -> str:
    s = (s or "").strip()
    if len(s) >= 2 and s[0] == s[-1] and s[0] in ('"', "'"):
        s = s[1:-1].strip()
    return s


async def _run_generate(app_name: str) -> dict:
    prompt = GENERATE_PROMPT_TEMPLATE.format(app_name=app_name)
    text = await _complete_text(prompt, allowed_tools=["Read", "Glob", "Grep"])
    if not text:
        raise SystemExit("No assistant text received from Claude Agent SDK")
    start = text.index("{")
    end = text.rindex("}") + 1
    return json.loads(text[start:end])


def generate(app_name: str) -> dict:
    if not app_name:
        raise ValueError("generate() requires an explicit iOS app name")
    return anyio.run(_run_generate, app_name)


async def _run_probe() -> str:
    return await _complete_text("Reply with exactly: OK")


def probe() -> str:
    """Smoke-test the Claude Agent SDK — verifies auth and quota cheaply.
    Raises SystemExit on failure.
    """
    text = anyio.run(_run_probe)
    if not (text or "").strip():
        raise SystemExit("Claude Agent SDK probe returned empty response")
    return text


def _format_attempts(history: list, limit: int) -> str:
    lines = []
    for label, text in history:
        length = len(text)
        over = length - limit
        over_note = f", over limit by {over}" if over > 0 else ""
        lines.append(f"  [{label}, {length} chars{over_note}]: {text}")
    return "\n".join(lines)


def shorten_english(field: str, text: str, limit: int, max_attempts: int = 3) -> str:
    """Ask Claude to shorten the English copy to at most `limit` characters."""
    hint = FIELD_SHORTEN_HINTS.get(field, "")
    hint_block = f"{hint}\n" if hint else ""
    history = [("Original", text)]
    for attempt_idx in range(1, max_attempts + 1):
        attempts_block = _format_attempts(history, limit)
        prompt = (
            f"Shorten this App Store {field} to AT MOST {limit} characters.\n"
            f"This is attempt {attempt_idx} of {max_attempts}. "
            f"Be MORE AGGRESSIVE than any prior attempt below.\n"
            f"The English will be auto-translated into 35 languages; translations can "
            f"expand by 30-60%, so err on the side of very short.\n"
            f"{hint_block}"
            f"\nHistory (all over the limit):\n{attempts_block}\n\n"
            f"Output ONLY the new shortened text — no quotes, no prose, no explanation."
        )
        result = _strip_wrap(anyio.run(_complete_text, prompt))
        if result and len(result) <= limit:
            return result
        if result:
            history.append((f"Attempt {attempt_idx}", result))
    return history[-1][1][:limit]


def translate_short(
    field: str, english_text: str, locale_code: str, limit: int, max_attempts: int = 3
) -> str:
    """Translate English into the locale's language, fitting `limit` characters."""
    hint = FIELD_SHORTEN_HINTS.get(field, "")
    hint_block = f"{hint}\n" if hint else ""
    prior = []
    for attempt_idx in range(1, max_attempts + 1):
        prior_block = ""
        if prior:
            prior_block = (
                f"\nPrior translation attempts (all over the limit):\n"
                f"{_format_attempts(prior, limit)}\n"
            )
        prompt = (
            f"Translate this English App Store {field} into the language for locale code "
            f"'{locale_code}'. Keep it AT MOST {limit} characters.\n"
            f"This is attempt {attempt_idx} of {max_attempts}."
            + (" Be MORE AGGRESSIVE than any prior attempt below." if prior else "")
            + f"\n{hint_block}"
            f"\nEnglish source:\n{english_text}\n{prior_block}\n"
            f"Output ONLY the new translated text — no quotes, no prose, no explanation."
        )
        result = _strip_wrap(anyio.run(_complete_text, prompt))
        if result and len(result) <= limit:
            return result
        if result:
            prior.append((f"Attempt {attempt_idx}", result))
    return (prior[-1][1] if prior else english_text)[:limit]
