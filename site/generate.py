#!/usr/bin/env python3
"""Fetch live public GitHub data, regenerate the profile poster SVG, data.json and index.html."""

import base64
import datetime as dt
import io
import json
import math
import os
import pathlib
import subprocess
import sys
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
SITE = ROOT / "site"
ASSETS = ROOT / "assets"
FONTS = ASSETS / "fonts"

LOGIN = "DexopT"
TOKEN = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN") or ""
API = "https://api.github.com"

LATIN = "U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD"
LATIN_EXT = "U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7, U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F, U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C0, U+2113, U+2C60-2C7F, U+A720-A7FF"

W = 1100
PAD = 56
X0 = PAD
X1 = W - PAD
CW = X1 - X0

PAPER = "#f5f1e8"
PAPER2 = "#ece7db"
INK = "#1b1611"
INK2 = "#47413c"
INK3 = "#655f59"
RULE = "#d8d1c3"
RULE2 = "#b9b1a1"
SIGNAL = "#ce2706"
SIGNAL_INK = "#aa1004"

MONTHS = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]

MAP_LABEL = {
    "LK-Bootloader-Security-Research": "LK-Bootloader",
    "neuro-symbolic-coder-13M": "neuro-symbolic",
}

LABEL_POS = {
    "MCE": "above",
    "ThreadMind": "left",
    "LK-Bootloader-Security-Research": "above",
    "NoskScan": "left",
    "AHME-MCP": "right",
    "tda-fast": "above",
    "avd-kernelsu-ci": "above",
    "neuro-symbolic-coder-13M": "below",
    "BERTURK": "below",
    "GlitchOverlay": "above",
}


def gh(path, method="GET", body=None):
    req = urllib.request.Request(API + path, method=method)
    req.add_header("Accept", "application/vnd.github+json")
    req.add_header("User-Agent", LOGIN + "-dossier")
    if TOKEN:
        req.add_header("Authorization", "Bearer " + TOKEN)
    payload = None
    if body is not None:
        payload = json.dumps(body).encode("utf-8")
        req.add_header("Content-Type", "application/json")
    with urllib.request.urlopen(req, data=payload, timeout=40) as resp:
        return json.loads(resp.read().decode("utf-8"))


def graphql(query, variables):
    data = gh("/graphql", "POST", {"query": query, "variables": variables})
    return data["data"]


def fetch_all():
    today = dt.datetime.now(dt.timezone.utc).date()
    user = gh("/users/" + LOGIN)
    repos_raw = gh("/users/%s/repos?per_page=100&type=owner" % LOGIN)
    repos_raw = [r for r in repos_raw if r["name"].lower() != LOGIN.lower()]

    gql = graphql(
        """
        query($login: String!) {
          user(login: $login) {
            pinnedItems(first: 6, types: REPOSITORY) { nodes { ... on Repository { name } } }
            repositories(first: 100, ownerAffiliations: OWNER, isFork: false) {
              nodes { name languages(first: 10) { edges { size node { name color } } } }
            }
          }
        }
        """,
        {"login": LOGIN},
    )["user"]
    pinned_order = [n["name"] for n in gql["pinnedItems"]["nodes"] if n and n.get("name")]

    lang_bytes = {}
    lang_color = {}
    for node in gql["repositories"]["nodes"]:
        agg = {}
        for edge in node["languages"]["edges"]:
            name = edge["node"]["name"]
            agg[name] = agg.get(name, 0) + edge["size"]
            if edge["node"].get("color"):
                lang_color[name] = edge["node"]["color"]
        lang_bytes[node["name"]] = agg

    original = [r for r in repos_raw if not r["fork"]]
    fork_count = len(repos_raw) - len(original)

    repos = []
    for r in original:
        name = r["name"]
        agg = lang_bytes.get(name, {})
        code_bytes = sum(agg.values())
        primary = r.get("language")
        site = r.get("homepage") or None
        if not site and r.get("has_pages"):
            site = "https://dexopt.github.io/%s/" % name
        license_id = (r.get("license") or {}).get("spdx_id")
        if license_id in (None, "NOASSERTION", "OTHER"):
            license_id = None
        map_label = MAP_LABEL.get(name, name)
        if len(map_label) > 18:
            map_label = map_label[:16].rstrip("-") + "…"
        repos.append({
            "name": name,
            "desc": r.get("description"),
            "lang": primary,
            "color": lang_color.get(primary) if primary else None,
            "stars": r.get("stargazers_count", 0),
            "forks": r.get("forks_count", 0),
            "created": (r.get("created_at") or "")[:10],
            "pushed": (r.get("pushed_at") or "")[:10],
            "license": license_id,
            "bytes": code_bytes,
            "topics": r.get("topics") or [],
            "url": r["html_url"],
            "site": site,
            "pinned": name in pinned_order,
            "mapLabel": map_label,
            "labelPos": LABEL_POS.get(name, "above"),
        })

    def featured(repo):
        if repo["name"] in pinned_order:
            return (0, pinned_order.index(repo["name"]), 0)
        return (1, -repo["stars"], -dt.date.fromisoformat(repo["created"]).toordinal())

    repos.sort(key=featured)

    lang_totals = {}
    for r in original:
        for lname, size in lang_bytes.get(r["name"], {}).items():
            lang_totals[lname] = lang_totals.get(lname, 0) + size
    primary_counts = {}
    for r in original:
        if r.get("language"):
            primary_counts[r["language"]] = primary_counts.get(r["language"], 0) + 1
    languages = [
        {
            "name": name,
            "color": lang_color.get(name, "#8a8a8a"),
            "bytes": size,
            "primary": primary_counts.get(name, 0),
        }
        for name, size in sorted(lang_totals.items(), key=lambda kv: -kv[1])
    ]

    years_q = graphql(
        "query($login: String!) { user(login: $login) { contributionsCollection { contributionYears } } }",
        {"login": LOGIN},
    )["user"]["contributionsCollection"]["contributionYears"]
    years = []
    for y in sorted(set(years_q)):
        frm = "%d-01-01T00:00:00Z" % y
        if y == today.year:
            to = today.isoformat() + "T23:59:59Z"
        else:
            to = "%d-12-31T23:59:59Z" % y
        cc = graphql(
            """
            query($login: String!, $from: DateTime!, $to: DateTime!) {
              user(login: $login) {
                contributionsCollection(from: $from, to: $to) {
                  totalCommitContributions
                  totalRepositoryContributions
                  contributionCalendar {
                    totalContributions
                    weeks { contributionDays { date contributionCount } }
                  }
                }
              }
            }
            """,
            {"login": LOGIN, "from": frm, "to": to},
        )["user"]["contributionsCollection"]
        days = []
        for week in cc["contributionCalendar"]["weeks"]:
            for day in week["contributionDays"]:
                if day["contributionCount"] > 0:
                    days.append([day["date"], day["contributionCount"]])
        years.append({
            "year": y,
            "total": cc["contributionCalendar"]["totalContributions"],
            "commits": cc["totalCommitContributions"],
            "repos": cc["totalRepositoryContributions"],
            "days": days,
        })
    years.sort(key=lambda item: item["year"])

    last_push = max([r["pushed"] for r in repos] or [today.isoformat()])
    data = {
        "snapshot": today.isoformat(),
        "profile": {
            "login": user["login"],
            "name": user.get("name") or user["login"],
            "joined": (user.get("created_at") or "")[:10],
            "followers": user.get("followers", 0),
            "following": user.get("following", 0),
            "publicRepos": len(repos_raw),
            "originalRepos": len(original),
            "forks": fork_count,
            "lastPush": last_push,
        },
        "totals": {
            "stars": sum(r["stars"] for r in repos),
            "forks": sum(r["forks"] for r in repos),
            "contributions": sum(y["total"] for y in years),
        },
        "years": years,
        "languages": languages,
        "repos": repos,
        "_avatar_url": user.get("avatar_url"),
    }
    return data


def fetch_avatar_duotone(url):
    if not url:
        return (ASSETS / "avatar.jpg").read_bytes()
    req = urllib.request.Request(url + ("&" if "?" in url else "?") + "s=460", headers={"User-Agent": LOGIN + "-dossier"})
    raw = urllib.request.urlopen(req, timeout=40).read()
    try:
        from PIL import Image, ImageOps
    except Exception:
        (ASSETS / "avatar.jpg").write_bytes(raw)
        return raw
    img = ImageOps.exif_transpose(Image.open(io.BytesIO(raw)).convert("RGB"))
    site_img = img.resize((360, 360), Image.LANCZOS)
    site_img.save(str(ASSETS / "avatar.jpg"), "JPEG", quality=80, optimize=True)
    img = img.resize((440, 440), Image.LANCZOS)
    gray = ImageOps.grayscale(img).point(lambda v: min(255, int(v * 1.1)))
    red = gray.point(lambda v: v * 206 // 255)
    green = gray.point(lambda v: v * 39 // 255)
    blue = gray.point(lambda v: v * 6 // 255)
    out = io.BytesIO()
    Image.merge("RGB", (red, green, blue)).save(out, "JPEG", quality=82, optimize=True)
    return out.getvalue()


def esc(s):
    return (str(s).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
            .replace('"', "&quot;").replace("'", "&apos;"))


def fmt_date(iso, year=True):
    if not iso:
        return ""
    y, m, d = iso.split("-")
    s = "%d %s" % (int(d), MONTHS[int(m) - 1])
    return s + " " + y if year else s


def fmt_int(n):
    return "{:,}".format(int(n))


def fmt_pct(frac):
    return "%.1f%%" % (frac * 100)


def fmt_kb(n):
    return "{:,} KB".format(int(round(n / 1024.0)))


def lum(hex_color):
    c = hex_color.lstrip("#")
    if len(c) == 3:
        c = "".join(ch * 2 for ch in c)
    vals = []
    for i in (0, 2, 4):
        u = int(c[i:i + 2], 16) / 255.0
        vals.append(u / 12.92 if u <= 0.03928 else ((u + 0.055) / 1.055) ** 2.4)
    return 0.2126 * vals[0] + 0.7152 * vals[1] + 0.0722 * vals[2]


def text_on(hex_color):
    return INK if lum(hex_color) > 0.36 else PAPER


def wrap_text(text, size, width, factor=0.52):
    max_chars = max(12, int(width / (size * factor)))
    lines = []
    current = ""
    for word in text.split():
        if not current:
            current = word
        elif len(current) + 1 + len(word) <= max_chars:
            current += " " + word
        else:
            lines.append(current)
            current = word
    if current:
        lines.append(current)
    return lines


_FONT_CACHE = {}


def text_width(text, size, stem="Newsreader-normal-500"):
    try:
        from fontTools.ttLib import TTFont
        if stem not in _FONT_CACHE:
            _FONT_CACHE[stem] = TTFont(str(FONTS / (stem + "-latin.woff2")))
        font = _FONT_CACHE[stem]
        cmap = font.getBestCmap()
        hmtx = font["hmtx"]
        upm = font["head"].unitsPerEm
        total = 0
        for ch in text:
            gname = cmap.get(ord(ch))
            total += hmtx[gname][0] if gname else upm * 0.5
        return total / float(upm) * size
    except Exception:
        return len(text) * size * 0.66


def plural(n, one, many):
    return "%s %s" % (fmt_int(n), one if n == 1 else many)


def truncate(text, limit):
    if not text:
        return "No description provided."
    if len(text) <= limit:
        return text
    return text[:limit - 1].rstrip() + "…"


def txt(x, y, s, cls, size, fill, anchor="start", ls=None, weight=None, style=None, extra=""):
    attrs = ' x="%.1f" y="%.1f" class="%s" font-size="%s" fill="%s"' % (x, y, cls, size, fill)
    if anchor != "start":
        attrs += ' text-anchor="%s"' % anchor
    if ls:
        attrs += ' letter-spacing="%s"' % ls
    if weight:
        attrs += ' font-weight="%s"' % weight
    if style:
        attrs += ' font-style="%s"' % style
    if extra:
        attrs += " " + extra
    return "<text%s>%s</text>" % (attrs, esc(s))


def rect(x, y, w, h, fill="none", stroke=None, sw=1, extra=""):
    attrs = ' x="%.1f" y="%.1f" width="%.1f" height="%.1f" fill="%s"' % (x, y, w, h, fill)
    if stroke:
        attrs += ' stroke="%s" stroke-width="%s"' % (stroke, sw)
    if extra:
        attrs += " " + extra
    return "<rect%s/>" % attrs


def line(x1, y1, x2, y2, stroke, sw=1, dash=None, extra=""):
    attrs = ' x1="%.1f" y1="%.1f" x2="%.1f" y2="%.1f" stroke="%s" stroke-width="%s"' % (x1, y1, x2, y2, stroke, sw)
    if dash:
        attrs += ' stroke-dasharray="%s"' % dash
    if extra:
        attrs += " " + extra
    return "<line%s/>" % attrs


def font_css():
    faces = [
        ("Dossier Serif", "normal", 500, "Newsreader-normal-500"),
        ("Dossier Serif", "italic", 400, "Newsreader-italic-400"),
        ("Dossier Sans", "normal", 400, "IBMPlexSans-normal-400"),
        ("Dossier Mono", "normal", 400, "IBMPlexMono-normal-400"),
    ]
    chunks = []
    for family, style, weight, stem in faces:
        for suffix, rng in (("latin", LATIN), ("latin-ext", LATIN_EXT)):
            path = FONTS / ("%s-%s.woff2" % (stem, suffix))
            b64 = base64.b64encode(path.read_bytes()).decode("ascii")
            chunks.append(
                "@font-face{font-family:'%s';font-style:%s;font-weight:%s;"
                "src:url(data:font/woff2;base64,%s) format('woff2');unicode-range:%s;}"
                % (family, style, weight, b64, rng)
            )
    chunks.append(".serif{font-family:'Dossier Serif','Iowan Old Style','Palatino Linotype',Georgia,serif}")
    chunks.append(".sans{font-family:'Dossier Sans',-apple-system,'Segoe UI',Helvetica,Arial,sans-serif}")
    chunks.append(".mono{font-family:'Dossier Mono',ui-monospace,'SF Mono',Menlo,Consolas,monospace}")
    return "\n".join(chunks)


def year_series(year, days, snapshot):
    y = int(year)
    start = dt.date(y, 1, 1)
    if str(y) == snapshot[:4]:
        end = dt.date.fromisoformat(snapshot)
    else:
        end = dt.date(y, 12, 31)
    n = (end - start).days + 1
    counts = {}
    for iso, count in days:
        counts[iso] = count
    series = []
    for i in range(n):
        d = start + dt.timedelta(days=i)
        series.append((d, counts.get(d.isoformat(), 0)))
    return series


def build_svg(data, duo_bytes):
    p = data["profile"]
    totals = data["totals"]
    years = data["years"]
    langs = data["languages"]
    repos = data["repos"]
    latest = years[-1] if years else {"year": dt.date.today().year, "total": 0, "commits": 0, "repos": 0, "days": []}
    latest_active = latest
    for y in reversed(years):
        if y["total"] > 0:
            latest_active = y
            break
    snap_year = data["snapshot"][:4]
    total_bytes = sum(l["bytes"] for l in langs) or 1
    top_two = langs[:2]
    next_two = langs[2:4]
    top_two_names = " and ".join(l["name"] for l in top_two) or "code"
    next_two_names = " and ".join(l["name"] for l in next_two) or "other languages"
    top_share = fmt_pct(sum(l["bytes"] for l in top_two) / total_bytes)
    created_this_year = sum(1 for r in repos if r["created"][:4] == snap_year)

    parts = []
    add = parts.append

    # ============ HERO ============
    top = 44
    add(txt(X0, top + 16, "GITHUB PROFILE · PUBLIC DATA", "mono", 12.5, INK3, ls=1.6))
    add(txt(X1, top + 16, "SNAPSHOT " + fmt_date(data["snapshot"]).upper(), "mono", 12.5, INK3, anchor="end", ls=1.6))

    asz = 232
    ax = X1 - asz
    ay = top + 4
    add(rect(ax + 10, ay + 10, asz, asz, SIGNAL))
    add('<image x="%d" y="%d" width="%d" height="%d" preserveAspectRatio="xMidYMid slice" href="data:image/jpeg;base64,%s"/>'
        % (ax, ay, asz, asz, base64.b64encode(duo_bytes).decode("ascii")))
    add(rect(ax, ay, asz, asz, "none", stroke=INK, sw=1))
    add('<path d="M %d %d h 10 M %d %d v 10" stroke="%s" stroke-width="1" fill="none"/>' % (ax - 14, ay - 9, ax - 9, ay - 14, INK))
    add('<path d="M %d %d h -10 M %d %d v 10" stroke="%s" stroke-width="1" fill="none"/>' % (ax + asz + 14, ay - 9, ax + asz + 9, ay - 14, INK))
    add('<path d="M %d %d h 10 M %d %d v -10" stroke="%s" stroke-width="1" fill="none"/>' % (ax - 14, ay + asz + 9, ax - 9, ay + asz + 14, INK))
    add('<path d="M %d %d h -10 M %d %d v -10" stroke="%s" stroke-width="1" fill="none"/>' % (ax + asz + 14, ay + asz + 9, ax + asz + 9, ay + asz + 14, INK))
    add(txt(ax + asz, ay + asz + 26, "Fig. 1 · @" + p["login"] + " · joined " + fmt_date(p["joined"]), "mono", 11.5, INK3, anchor="end"))

    name_one, _, name_rest = p["name"].partition(" ")
    if not name_rest:
        name_one, name_rest = p["name"], ""
    add(txt(X0, top + 106, name_one, "serif", 86, INK, weight=400, style="italic"))
    if name_rest:
        add(txt(X0, top + 194, name_rest.upper(), "serif", 94, INK, weight=500))

    hy = top + 194 + 48
    add(txt(X0, hy, "@" + p["login"], "mono", 15, INK))
    add('<circle cx="%d" cy="%d" r="4.5" fill="%s"/>' % (X0 + 92, hy - 5, SIGNAL))
    add(txt(X0 + 104, hy, "ACTIVE", "mono", 13, SIGNAL_INK, ls=1.4))
    add(txt(X0 + 186, hy, "Last push " + fmt_date(p["lastPush"]), "mono", 13, INK3))

    deck = [
        "Security tooling, agent infrastructure, and firmware research.",
        "%d of %d public repositories were created in %s." % (created_this_year, len(repos), snap_year),
        "Most of the code is %s." % top_two_names,
    ]
    dy = hy + 46
    for i, line_text in enumerate(deck):
        add(txt(X0, dy + i * 27, line_text, "sans", 19.5, INK2))

    ledger_top = 432
    ledger_bottom = 524
    add(line(X0, ledger_top, X1, ledger_top, RULE2))
    add(line(X0, ledger_bottom, X1, ledger_bottom, RULE))
    items = [
        ("PUBLIC REPOSITORIES", fmt_int(p["publicRepos"])),
        ("STARS EARNED", fmt_int(totals["stars"])),
        ("FORKS", fmt_int(totals["forks"])),
        ("FOLLOWERS", fmt_int(p["followers"])),
        ("CONTRIBUTIONS", fmt_int(totals["contributions"])),
    ]
    col_w = CW / 5.0
    for i, (label, value) in enumerate(items):
        cx = X0 + i * col_w
        lx = cx if i == 0 else cx + 16
        add(txt(lx, ledger_top + 26, label, "mono", 11.5, INK3, ls=1.2))
        add(txt(lx, ledger_top + 76, value, "serif", 42, INK, weight=500))
        if i > 0:
            add(line(cx, ledger_top, cx, ledger_bottom, RULE))

    # ============ Section head helper ============
    def sec_head(y, num, title, intro):
        add(txt(X0, y + 30, num, "mono", 14, SIGNAL_INK, ls=1.5))
        add(txt(X0 + 44, y + 30, title, "serif", 44, INK, weight=500))
        intro_lines = wrap_text(intro, 18.5, CW)
        base0 = y + 72
        for i, lt in enumerate(intro_lines):
            add(txt(X0, base0 + i * 27, lt, "sans", 18.5, INK2))
        return base0 + (len(intro_lines) - 1) * 27

    y_cursor = ledger_bottom

    # ============ 01 SIGNAL ============
    y_cursor += 40
    y_after = sec_head(
        y_cursor, "01", "Contribution signal",
        "Every public contribution since the account opened. %d of %d contributions landed in %d, across %d active days."
        % (latest_active["total"], totals["contributions"], latest_active["year"], len(latest_active["days"])),
    )
    series = year_series(latest["year"], latest["days"], data["snapshot"])
    n = len(series)
    max_c = max([c for _, c in series] + [1])
    cx0, cx1 = 86, X1
    cy0 = y_after + 44
    cy1 = cy0 + 176

    def sx(i):
        return cx0 if n <= 1 else cx0 + (i / float(n - 1)) * (cx1 - cx0)

    def sy(c):
        return cy1 - (c / float(max_c)) * (cy1 - cy0)

    tick_step = 1 if max_c <= 2 else int(math.ceil(max_c / 2.0))
    tick = 0
    ticks = []
    while tick <= max_c:
        ticks.append(tick)
        tick += tick_step
    if ticks[-1] != max_c:
        ticks.append(max_c)
    for v in ticks:
        yy = sy(v)
        if v > 0:
            add(line(cx0, yy, cx1, yy, RULE, 1))
        add(txt(cx0 - 8, yy + 4, str(v), "mono", 12, INK3, anchor="end"))
    add(line(cx0, cy1, cx1, cy1, RULE2, 1))

    for m in range(12):
        idx = -1
        for i, (d, _) in enumerate(series):
            if d.month == m + 1:
                idx = i
                break
        if idx < 0:
            continue
        mx = sx(idx)
        add(line(mx, cy1, mx, cy1 + 4, RULE2, 1))
        anchor = "end" if mx > cx1 - 26 else "start"
        add(txt(mx + (-2 if anchor == "end" else 2), cy1 + 20, MONTHS[m], "mono", 11.5, INK3, anchor=anchor))

    path_pts = []
    for i, (_, c) in enumerate(series):
        path_pts.append("%.1f %.1f" % (sx(i), sy(c)))
    line_d = "M " + " L ".join(path_pts)
    area_d = line_d + " L %.1f %.1f L %.1f %.1f Z" % (cx1, cy1, cx0, cy1)
    add('<path d="%s" fill="%s" fill-opacity="0.13"/>' % (area_d, SIGNAL))
    add('<path d="%s" fill="none" stroke="%s" stroke-width="2" stroke-linejoin="round" stroke-linecap="round"/>' % (line_d, INK))

    peak = max(latest["days"], key=lambda d: d[1]) if latest["days"] else None
    peak_iso = peak[0] if peak else None
    for iso, count in latest["days"]:
        idx = -1
        for i, (d, _) in enumerate(series):
            if d.isoformat() == iso:
                idx = i
                break
        if idx < 0:
            continue
        is_peak = iso == peak_iso and max_c >= 3
        add('<circle cx="%.1f" cy="%.1f" r="%.1f" fill="%s" stroke="%s" stroke-width="%s"/>'
            % (sx(idx), sy(count), 5 if is_peak else 3, SIGNAL if is_peak else SIGNAL_INK, PAPER, 1.5 if is_peak else 0))
    if peak_iso and max_c >= 3:
        idx = [i for i, (d, _) in enumerate(series) if d.isoformat() == peak_iso][0]
        label = fmt_date(peak_iso, year=False) + " · " + str(max_c)
        lw = text_width(label, 13, "IBMPlexMono-normal-400")
        px = sx(idx)
        if px - 12 - lw >= cx0:
            add(txt(px - 12, sy(max_c) + 4, label, "mono", 13, INK, anchor="end"))
        else:
            add(txt(px + 12, sy(max_c) + 4, label, "mono", 13, INK))

    stats_top = cy1 + 48
    add(line(X0, stats_top, X1, stats_top, RULE))
    peak_text = (fmt_date(peak_iso, year=False) + " · " + str(peak[1])) if peak else "0"
    stat_items = [
        ("CONTRIBUTIONS", fmt_int(latest["total"]), 30),
        ("ACTIVE DAYS", fmt_int(len(latest["days"])), 30),
        ("COMMIT CONTRIBUTIONS", fmt_int(latest["commits"]), 30),
        ("REPOSITORIES CREATED", fmt_int(latest["repos"]), 30),
        ("PEAK DAY", peak_text, 25),
    ]
    for i, (label, value, size) in enumerate(stat_items):
        cx = X0 + i * col_w
        lx = cx if i == 0 else cx + 16
        add(txt(lx, stats_top + 26, label, "mono", 11, INK3, ls=1.1))
        add(txt(lx, stats_top + 66, value, "serif", size, INK, weight=500))
        if i > 0:
            add(line(cx, stats_top, cx, stats_top + 66, RULE))

    y_div = stats_top + 66 + 42
    add(line(X0, y_div, X1, y_div, RULE))

    # ============ 02 STACK ============
    y_cursor = y_div + 40
    y_after = sec_head(
        y_cursor, "02", "Language composition",
        "Byte counts across the %d original public repositories. %s hold %s of the code; most of the rest is %s."
        % (p["originalRepos"], top_two_names, top_share, next_two_names),
    )
    bar_y = y_after + 40
    bar_h = 56
    add(rect(X0, bar_y, CW, bar_h, PAPER, stroke=INK, sw=1))
    inner_x = X0 + 3
    inner_w = CW - 6
    gap = 2
    usable = inner_w - gap * (len(langs) - 1)
    cur_x = inner_x
    for l in langs:
        wseg = usable * l["bytes"] / float(total_bytes)
        add(rect(cur_x, bar_y + 3, wseg, bar_h - 6, l["color"]))
        share = l["bytes"] / float(total_bytes)
        if share >= 0.08:
            add(txt(cur_x + 10, bar_y + 36, "%s %s" % (l["name"], fmt_pct(share)), "mono", 13, text_on(l["color"])))
        cur_x += wseg + gap

    grid_top = bar_y + bar_h + 30
    add(line(X0, grid_top, X1, grid_top, RULE))
    shown_langs = langs[:8]
    col2_x = X0 + CW / 2.0 + 8
    for i, l in enumerate(shown_langs):
        colx = X0 if i % 2 == 0 else col2_x
        row = i // 2
        base = grid_top + 30 + row * 34
        share = l["bytes"] / float(total_bytes)
        add(rect(colx, base - 10, 10, 10, l["color"], stroke=RULE2, sw=0.5))
        add(txt(colx + 22, base, l["name"], "sans", 17, INK))
        add(txt(colx + CW / 2.0 - 16, base, fmt_pct(share) + " · " + fmt_kb(l["bytes"]), "mono", 13, INK2, anchor="end"))
    rows_count = int(math.ceil(len(shown_langs) / 2.0))
    total_note_y = grid_top + 30 + rows_count * 34 + 6
    add(txt(X0, total_note_y, "Total %s MB of code across %d original repositories. Language bytes from GitHub."
            % ("%.1f" % (total_bytes / 1048576.0), p["originalRepos"]), "mono", 12, INK3))
    y_div = total_note_y + 30
    add(line(X0, y_div, X1, y_div, RULE))

    # ============ 03 WORK ============
    y_cursor = y_div + 40
    y_after = sec_head(
        y_cursor, "03", "Repository index",
        "Original public repositories, pinned first. Full records live in the interactive dossier.",
    )
    rows_top = y_after + 28
    row_h = 68
    for i, r in enumerate(repos):
        ry = rows_top + i * row_h
        add(txt(X0, ry + 27, "%02d" % (i + 1), "mono", 13, INK3))
        add(txt(X0 + 42, ry + 27, r["name"], "serif", 26, INK, weight=500))
        if r["pinned"]:
            name_w = text_width(r["name"], 26, "Newsreader-normal-500")
            bx = X0 + 42 + name_w + 16
            add(rect(bx, ry + 12, 8, 8, SIGNAL))
            add(txt(bx + 14, ry + 21, "PINNED", "mono", 10.5, SIGNAL_INK, ls=1.2))
        add(txt(X0 + 42, ry + 51, truncate(r["desc"], 92), "sans", 15.5, INK2 if r["desc"] else INK3))
        lang_label = r["lang"] or "No language"
        meta = "%s · %s · %s" % (lang_label, plural(r["stars"], "star", "stars"), plural(r["forks"], "fork", "forks"))
        add(txt(X1, ry + 27, meta, "mono", 12.5, INK2, anchor="end"))
        add(txt(X1, ry + 50, "pushed " + fmt_date(r["pushed"]), "mono", 11.5, INK3, anchor="end"))
        if i < len(repos) - 1:
            add(line(X0, ry + row_h - 1, X1, ry + row_h - 1, RULE))
    rows_end = rows_top + len(repos) * row_h
    y_div = rows_end + 22
    add(line(X0, y_div, X1, y_div, RULE))

    # ============ 04 MAP ============
    y_cursor = y_div + 40
    y_after = sec_head(
        y_cursor, "04", "Output, mapped",
        "Position by creation date, height by stars, circle size by code base.",
    )
    m_top = y_after + 48
    m_bottom = m_top + 244
    mx0, mx1 = 86, X1
    dates = [dt.date.fromisoformat(r["created"]).toordinal() for r in repos]
    min_t, max_t = min(dates), max(dates)
    pad_t = (max_t - min_t) * 0.07 or 30
    t0, t1 = min_t - pad_t, max_t + pad_t

    def msx(ordinal):
        return mx0 + (ordinal - t0) / float(t1 - t0) * (mx1 - mx0)

    max_stars = max([18] + [r["stars"] for r in repos])
    max_bytes = max([1] + [r["bytes"] for r in repos])

    def msy(stars):
        return m_bottom - (math.sqrt(stars) / math.sqrt(max_stars)) * (m_bottom - m_top)

    def mrad(b):
        return max(4.0, 4.0 + 8.0 * math.sqrt(b / float(max_bytes)))

    add(txt(X0, m_top - 20, "↑ STARS", "mono", 11, INK3, ls=1.2))
    y_ticks = [1, 2, 5, 10, max_stars]
    seen = set()
    for v in y_ticks:
        if v in seen or v > max_stars:
            continue
        seen.add(v)
        yy = msy(v)
        add(line(mx0, yy, mx1, yy, RULE, 1, dash="3 4"))
        add(txt(mx0 - 8, yy + 4, str(v), "mono", 12, INK3, anchor="end"))
    add(line(mx0, m_bottom, mx1, m_bottom, RULE2, 1))
    add(txt(mx0 - 8, m_bottom + 4, "0", "mono", 12, INK3, anchor="end"))

    start_date = dt.date.fromordinal(min_t)
    end_date = dt.date.fromordinal(max_t)
    year_cursor = start_date.year
    month_cursor = start_date.month
    while True:
        if month_cursor in (1, 4, 7, 10):
            tick_date = dt.date(year_cursor, month_cursor, 1)
            if tick_date.toordinal() > max_t + pad_t:
                break
            if tick_date.toordinal() >= t0:
                tx = msx(tick_date.toordinal())
                if tx <= mx1 - 128:
                    add(line(tx, m_bottom, tx, m_bottom + 4, RULE2, 1))
                    add(txt(tx, m_bottom + 42, "%s %d" % (MONTHS[month_cursor - 1], year_cursor), "mono", 11.5, INK3, anchor="middle"))
        month_cursor += 1
        if month_cursor > 12:
            month_cursor = 1
            year_cursor += 1
        if year_cursor > end_date.year + 1:
            break
    add(txt(X1, m_bottom + 42, "CREATED →", "mono", 11, INK3, anchor="end", ls=1.2))

    nodes = []
    for r in repos:
        nodes.append({
            "r": r,
            "cx": msx(dt.date.fromisoformat(r["created"]).toordinal()),
            "cy": msy(r["stars"]),
            "rr": mrad(r["bytes"]),
        })
    ordered = sorted(nodes, key=lambda n: n["cx"])
    for i in range(1, len(ordered)):
        a = ordered[i - 1]
        b = ordered[i]
        min_gap = a["rr"] + b["rr"] + 4
        if abs(a["cy"] - b["cy"]) < a["rr"] + b["rr"] and b["cx"] - a["cx"] < min_gap:
            push = (min_gap - (b["cx"] - a["cx"])) / 2.0
            a["cx"] = max(mx0 + a["rr"], a["cx"] - push)
            b["cx"] = min(mx1 - b["rr"], b["cx"] + push)

    for n in sorted(nodes, key=lambda x: -x["r"]["bytes"]):
        r = n["r"]
        cx, cy, rr = n["cx"], n["cy"], n["rr"]
        fill = r["color"] or PAPER2
        dash = "" if r["color"] else ' stroke-dasharray="3 3"'
        add('<circle cx="%.1f" cy="%.1f" r="%.1f" fill="%s" stroke="%s" stroke-width="1.5"%s/>'
            % (cx, cy, rr, fill, INK, dash))
        lx, ly, anchor = cx, cy - rr - 7, "middle"
        if r["labelPos"] == "below":
            ly = cy + rr + 13
        elif r["labelPos"] == "left":
            lx, ly, anchor = cx - rr - 6, cy + 4, "end"
        elif r["labelPos"] == "right":
            lx, ly, anchor = cx + rr + 6, cy + 4, "start"
        add(txt(lx, ly, r["mapLabel"], "mono", 12.5, INK, anchor=anchor,
                extra='paint-order="stroke" stroke="%s" stroke-width="3" stroke-linejoin="round"' % PAPER))

    legend_y = m_bottom + 82
    lx = X0
    legend_langs = [l for l in langs if l["primary"] > 0]
    for l in legend_langs:
        add(rect(lx, legend_y - 10, 10, 10, l["color"], stroke=RULE2, sw=0.5))
        add(txt(lx + 16, legend_y, l["name"], "mono", 11.5, INK2))
        lx += 16 + len(l["name"]) * 7.4 + 22
    add(rect(lx, legend_y - 10, 10, 10, PAPER2, stroke=RULE2, sw=1, extra='stroke-dasharray="2 2"'))
    add(txt(lx + 16, legend_y, "No language", "mono", 11.5, INK2))

    y_div = legend_y + 26
    add(line(X0, y_div, X1, y_div, RULE))

    # ============ FOOTER ============
    foot_y = y_div + 34
    add(txt(X0, foot_y, "Compiled from the public GitHub GraphQL API on %s" % fmt_date(data["snapshot"]), "mono", 11.5, INK3))
    add(txt(X0, foot_y + 20, "Private repositories excluded · refreshed daily by GitHub Actions", "mono", 11.5, INK3))
    add(txt(X1, foot_y, "github.com/%s" % p["login"], "mono", 11.5, INK3, anchor="end"))
    add(txt(X1, foot_y + 20, "dexopt.github.io/%s" % p["login"], "mono", 11.5, INK3, anchor="end"))
    height = int(foot_y + 54)

    header = ('<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="%d" viewBox="0 0 %d %d" role="img" '
              'aria-label="%s">' % (W, height, W, height,
                                   esc("DexopT public dossier: profile summary, contribution signal, language composition, repository index and output map")))
    style = "<style>" + font_css() + "</style>"
    bg = rect(0, 0, W, height, PAPER) + rect(0.5, 0.5, W - 1, height - 1, "none", stroke=RULE2, sw=1)
    return "\n".join([header, style, bg] + parts + ["</svg>", ""])


def main():
    data = fetch_all()
    avatar_url = data.pop("_avatar_url", None)
    duo = fetch_avatar_duotone(avatar_url)
    (ROOT / "data.json").write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    svg = build_svg(data, duo)
    (ASSETS / "dossier.svg").write_text(svg, encoding="utf-8")
    print("wrote assets/dossier.svg (%.0f KB)" % (len(svg.encode("utf-8")) / 1024.0))
    subprocess.check_call([sys.executable, str(SITE / "build.py")])


if __name__ == "__main__":
    main()
