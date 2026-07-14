import sys


def confirm(message: str, default: bool = False) -> bool:
    suffix = "[Y/n]" if default else "[y/N]"
    ans = input(f"{message} {suffix} ").strip().lower()
    if not ans:
        return default
    return ans in ("y", "yes")


def prompt(message: str, default: str = "") -> str:
    suffix = f" [{default}]" if default else ""
    ans = input(f"{message}{suffix}: ").strip()
    return ans or default


def section(title: str):
    print()
    print("=" * 72)
    print(f"  {title}")
    print("=" * 72)


def die(message: str):
    print(f"ERROR: {message}", file=sys.stderr)
    sys.exit(1)
