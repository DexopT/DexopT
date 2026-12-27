#!/usr/bin/env python3
"""Build the single-file interactive dossier (index.html) from site/template.tpl."""

import base64
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
SITE = ROOT / "site"

LATIN = "U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD"
LATIN_EXT = "U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7, U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F, U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C0, U+2113, U+2C60-2C7F, U+A720-A7FF"

FONTS = [
    ("Newsreader", "normal", "500", "Newsreader-normal-500"),
    ("Newsreader", "italic", "400", "Newsreader-italic-400"),
    ("IBM Plex Sans", "normal", "400", "IBMPlexSans-normal-400"),
    ("IBM Plex Sans", "normal", "500", "IBMPlexSans-normal-500"),
    ("IBM Plex Sans", "normal", "600", "IBMPlexSans-normal-600"),
    ("IBM Plex Mono", "normal", "400", "IBMPlexMono-normal-400"),
    ("IBM Plex Mono", "normal", "500", "IBMPlexMono-normal-500"),
]


def font_faces(fonts_dir: pathlib.Path) -> str:
    blocks = []
    for family, style, weight, stem in FONTS:
        for suffix, rng in (("latin", LATIN), ("latin-ext", LATIN_EXT)):
            path = fonts_dir / f"{stem}-{suffix}.woff2"
            data = base64.b64encode(path.read_bytes()).decode("ascii")
            blocks.append(
                "@font-face{font-family:'%s';font-style:%s;font-weight:%s;font-display:swap;"
                "src:url(data:font/woff2;base64,%s) format('woff2');unicode-range:%s;}"
                % (family, style, weight, data, rng)
            )
    return "\n".join(blocks)


def main() -> None:
    template = (SITE / "template.tpl").read_text(encoding="utf-8")
    tokens_css = (SITE / "tokens.css").read_text(encoding="utf-8").strip()
    data = json.loads((ROOT / "data.json").read_text(encoding="utf-8"))

    avatar = base64.b64encode((ROOT / "assets" / "avatar.jpg").read_bytes()).decode("ascii")
    data_json = json.dumps(data, ensure_ascii=False, separators=(",", ":")).replace("</", "<\\/")

    snapshot = data["snapshot"]
    joined = data["profile"]["joined"]
    last_push = data["profile"].get("lastPush") or snapshot

    html = template
    html = html.replace("/*__FONT_FACES__*/", font_faces(ROOT / "assets" / "fonts"))
    html = html.replace("/*__TOKENS_CSS__*/", tokens_css)
    html = html.replace("__AVATAR__", "data:image/jpeg;base64," + avatar)
    html = html.replace("/*__DATA_JSON__*/", data_json)
    html = html.replace("__LAST_PUSH__", last_push)
    html = html.replace("__JOINED__", joined)
    html = html.replace("__SNAPSHOT__", snapshot)

    out = ROOT / "index.html"
    out.write_text(html, encoding="utf-8")
    print(f"Built {out.relative_to(ROOT)} ({out.stat().st_size / 1024:.0f} KB)")


if __name__ == "__main__":
    main()
