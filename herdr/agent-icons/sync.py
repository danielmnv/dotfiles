"""Keep Agent sidebar labels in sync with Herdr's detected agents."""

import json
import os
import subprocess
import sys


# These codepoints are already mapped to sketchybar-app-font in Ghostty.
LOGOS = {
    "claude": "\uea88",
    "codex": "\uea93",
    "copilot": "\ueb0b",
    "opencode": "\uebec",
}
TOKEN = "agent_line"
OLD_TOKEN = "agent_logo"
SOURCE = "plugin:dotfiles.agent-icons"


def herdr(*args):
    binary = os.environ.get("HERDR_BIN_PATH", "herdr")
    return subprocess.run(
        [binary, *args], check=True, capture_output=True, text=True
    ).stdout


def main():
    response = json.loads(herdr("pane", "list"))
    panes = response["result"]["panes"]

    for pane in panes:
        pane_id = pane["pane_id"]
        agent = pane.get("agent")
        name = pane.get("display_agent") or agent
        logo = LOGOS.get(agent)
        desired = f"· {logo}  {name}" if logo else f"· {name}" if name else None
        tokens = pane.get("tokens", {})
        current = tokens.get(TOKEN)
        old_logo = tokens.get(OLD_TOKEN)
        if desired == current and old_logo is None:
            continue
        args = ["pane", "report-metadata", pane_id, "--source", SOURCE]
        if desired is not None:
            args.extend(["--token", f"{TOKEN}={desired}"])
        elif current is not None:
            args.extend(["--clear-token", TOKEN])
        if old_logo is not None:
            args.extend(["--clear-token", OLD_TOKEN])
        herdr(*args)


if __name__ == "__main__":
    try:
        main()
    except (KeyError, ValueError, subprocess.CalledProcessError) as exc:
        print(f"agent logo sync failed: {exc}", file=sys.stderr)
        sys.exit(1)
