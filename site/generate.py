#!/usr/bin/env python3
"""Fetch live public GitHub data and regenerate the wanted-poster profile SVG."""

import base64
import datetime as dt
import io
import json
import math
import os
import pathlib
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
ASSETS = ROOT / "assets"
FONTS = ASSETS / "fonts"

LOGIN = "DexopT"
DISPLAY_NAME = "Yılmaz Karaağaç"
ALIAS = "DexopT"
TOKEN = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN") or ""
API = "https://api.github.com"

W, H = 900, 1200

INK = "#33210f"
INK2 = "#563d22"
INK3 = "#735837"
PAPER = "#f4e4c2"
GREEN = ["#d2bd94", "#b9cd90", "#88b56a", "#53903f", "#2f6b2b"]

LATIN = "U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD"
LATIN_EXT = "U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7, U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F, U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C0, U+2113, U+2C60-2C7F, U+A720-A7FF"

MONTHS = ["JAN", "FEB", "MAR", "APR", "MAY", "JUN", "JUL", "AUG", "SEP", "OCT", "NOV", "DEC"]

FACES = [
    ("Wanted Display", 400, "Rye-400"),
    ("Wanted Slab", 400, "Bevan-400"),
    ("Wanted Condensed", 600, "BarlowCondensed-600"),
    ("Wanted Condensed", 700, "BarlowCondensed-700"),
]


def gh(path, method="GET", body=None):
    req = urllib.request.Request(API + path, method=method)
    req.add_header("Accept", "application/vnd.github+json")
    req.add_header("User-Agent", LOGIN + "-wanted")
    if TOKEN:
        req.add_header("Authorization", "Bearer " + TOKEN)
    payload = None
    if body is not None:
        payload = json.dumps(body).encode("utf-8")
        req.add_header("Content-Type", "application/json")
    with urllib.request.urlopen(req, data=payload, timeout=40) as resp:
        return json.loads(resp.read().decode("utf-8"))


def graphql(query, variables):
    resp = gh("/graphql", "POST", {"query": query, "variables": variables})
    return resp["data"]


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
            contributionsCollection {
              totalCommitContributions
              contributionCalendar {
                totalContributions
                weeks { contributionDays { date contributionCount } }
              }
            }
          }
        }
        """,
        {"login": LOGIN},
    )["user"]
    pinned_order = [n["name"] for n in gql["pinnedItems"]["nodes"] if n and n.get("name")]

    original = [r for r in repos_raw if not r["fork"]]
    fork_count = len(repos_raw) - len(original)

    repos = []
    for r in original:
        repos.append({
            "name": r["name"],
            "desc": r.get("description"),
            "lang": r.get("language"),
            "stars": r.get("stargazers_count", 0),
            "forks": r.get("forks_count", 0),
            "created": (r.get("created_at") or "")[:10],
            "pushed": (r.get("pushed_at") or "")[:10],
            "url": r["html_url"],
            "pinned": r["name"] in pinned_order,
        })

    def featured(repo):
        if repo["name"] in pinned_order:
            return (0, pinned_order.index(repo["name"]), 0)
        return (1, -repo["stars"], -dt.date.fromisoformat(repo["created"]).toordinal())

    repos.sort(key=featured)

    cc = gql["contributionsCollection"]
    weeks = []
    active_days = 0
    for week in cc["contributionCalendar"]["weeks"]:
        wd = []
        for day in week["contributionDays"]:
            wd.append({"date": day["date"], "count": day["contributionCount"]})
            if day["contributionCount"] > 0:
                active_days += 1
        weeks.append(wd)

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
            "repos": len(original),
        },
        "trail": {
            "total": cc["contributionCalendar"]["totalContributions"],
            "commits": cc["totalCommitContributions"],
            "activeDays": active_days,
            "from": weeks[0][0]["date"] if weeks and weeks[0] else None,
            "to": weeks[-1][-1]["date"] if weeks and weeks[-1] else None,
            "weeks": weeks,
        },
        "repos": repos,
        "_avatar_url": user.get("avatar_url"),
    }
    return data


def make_portrait(raw):
    from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageOps

    img = ImageOps.exif_transpose(Image.open(io.BytesIO(raw)).convert("RGB"))
    w, h = img.size
    side = min(w, h)
    img = img.crop(((w - side) // 2, (h - side) // 2, (w + side) // 2, (h + side) // 2))
    img = img.resize((560, 560), Image.LANCZOS)

    gray = ImageOps.autocontrast(ImageOps.grayscale(img), cutoff=1)
    smooth = gray.filter(ImageFilter.MedianFilter(3))
    poster = ImageOps.posterize(smooth, 4)

    edges = ImageOps.invert(smooth.filter(ImageFilter.FIND_EDGES))
    edges = ImageOps.autocontrast(edges)
    combined = ImageChops.multiply(poster, Image.eval(edges, lambda v: 150 + v * 105 // 255))

    hatch = Image.new("L", (560, 560), 255)
    hd = ImageDraw.Draw(hatch)
    for y in range(4, 560, 8):
        hd.line([(0, y), (560, y)], fill=232, width=1)
    combined = ImageChops.multiply(combined, hatch)

    out = ImageOps.colorize(combined, black="#2a1a0b", white="#f2e2c0", mid="#8a6637")
    buf = io.BytesIO()
    out.save(buf, "JPEG", quality=84, optimize=True)
    return buf.getvalue()


_FONT_TABLES = {}


def _tables(stem):
    if stem in _FONT_TABLES:
        return _FONT_TABLES[stem]
    from fontTools.ttLib import TTFont
    tables = []
    for suffix in ("latin", "latin-ext"):
        path = FONTS / ("%s-%s.woff2" % (stem, suffix))
        if not path.exists():
            continue
        f = TTFont(str(path))
        tables.append((f.getBestCmap(), f["hmtx"], f["head"].unitsPerEm))
    _FONT_TABLES[stem] = tables
    return tables


def text_width(text, size, stem):
    tables = _tables(stem)
    if not tables:
        return len(text) * size * 0.55
    upm = tables[0][2]
    total = 0
    for ch in text:
        width = None
        for cmap, hmtx, _ in tables:
            gname = cmap.get(ord(ch))
            if gname:
                width = hmtx[gname][0]
                break
        total += width if width is not None else upm * 0.5
    return total / float(upm) * size


def fit_text(text, size, stem, max_width, ls=0.0):
    text = text or ""
    if text_width(text, size, stem) + len(text) * ls <= max_width:
        return text
    while text and text_width(text + "…", size, stem) + (len(text) + 1) * ls > max_width:
        text = text[:-1]
    return text.rstrip() + "…"


def esc(s):
    return (str(s).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
            .replace('"', "&quot;").replace("'", "&apos;"))


def fmt_date(iso):
    if not iso:
        return ""
    y, m, d = iso.split("-")
    return "%d %s %s" % (int(d), MONTHS[int(m) - 1], y)


def font_css():
    chunks = []
    for family, weight, stem in FACES:
        for suffix, rng in (("latin", LATIN), ("latin-ext", LATIN_EXT)):
            path = FONTS / ("%s-%s.woff2" % (stem, suffix))
            b64 = base64.b64encode(path.read_bytes()).decode("ascii")
            chunks.append(
                "@font-face{font-family:'%s';font-style:normal;font-weight:%s;"
                "src:url(data:font/woff2;base64,%s) format('woff2');unicode-range:%s;}"
                % (family, weight, b64, rng)
            )
    chunks.append(".disp{font-family:'Wanted Display',Rye,Georgia,serif}")
    chunks.append(".slab{font-family:'Wanted Slab',Bevan,Rockwell,Georgia,serif}")
    chunks.append(".cond{font-family:'Wanted Condensed','Barlow Condensed','Arial Narrow',Arial,sans-serif}")
    return "\n".join(chunks)


def txt(x, y, s, cls, size, fill, anchor="start", ls=None, weight=None, extra=""):
    attrs = ' x="%.1f" y="%.1f" class="%s" font-size="%s" fill="%s"' % (x, y, cls, size, fill)
    if anchor != "start":
        attrs += ' text-anchor="%s"' % anchor
    if ls:
        attrs += ' letter-spacing="%s"' % ls
    if weight:
        attrs += ' font-weight="%s"' % weight
    if extra:
        attrs += " " + extra
    return "<text%s>%s</text>" % (attrs, esc(s))


def rect(x, y, w, h, fill="none", stroke=None, sw=1, rx=0, op=None):
    attrs = ' x="%.1f" y="%.1f" width="%.1f" height="%.1f" fill="%s"' % (x, y, w, h, fill)
    if stroke:
        attrs += ' stroke="%s" stroke-width="%s"' % (stroke, sw)
    if rx:
        attrs += ' rx="%s"' % rx
    if op is not None:
        attrs += ' fill-opacity="%s"' % op
    return "<rect%s/>" % attrs


def line(x1, y1, x2, y2, stroke, sw=1):
    return '<line x1="%.1f" y1="%.1f" x2="%.1f" y2="%.1f" stroke="%s" stroke-width="%s"/>' % (x1, y1, x2, y2, stroke, sw)


def circle(cx, cy, r, fill, stroke=None, sw=1):
    attrs = ' cx="%.1f" cy="%.1f" r="%.1f" fill="%s"' % (cx, cy, r, fill)
    if stroke:
        attrs += ' stroke="%s" stroke-width="%s"' % (stroke, sw)
    return "<circle%s/>" % attrs


def diamond(cx, cy, r, fill):
    pts = "%.1f,%.1f %.1f,%.1f %.1f,%.1f %.1f,%.1f" % (cx, cy - r, cx + r, cy, cx, cy + r, cx - r, cy)
    return '<polygon points="%s" fill="%s"/>' % (pts, fill)


def star(cx, cy, r, fill):
    pts = []
    for i in range(10):
        ang = -math.pi / 2 + i * math.pi / 5
        rr = r if i % 2 == 0 else r * 0.42
        pts.append("%.1f,%.1f" % (cx + rr * math.cos(ang), cy + rr * math.sin(ang)))
    return '<polygon points="%s" fill="%s"/>' % (" ".join(pts), fill)


def build_svg(data, portrait_bytes, parchment_bytes):
    p = data["profile"]
    totals = data["totals"]
    trail = data["trail"]
    repos = data["repos"]
    top = repos[:4]
    reward = totals["stars"] * 1000000

    parts = []
    add = parts.append

    add('<image x="0" y="0" width="%d" height="%d" preserveAspectRatio="none" href="data:image/jpeg;base64,%s"/>'
        % (W, H, base64.b64encode(parchment_bytes).decode("ascii")))

    add(rect(14, 14, W - 28, H - 28, "none", stroke=INK, sw=4, rx=5))
    add(rect(25, 25, W - 50, H - 50, "none", stroke=INK, sw=1.6, rx=4))
    for cx, cy in ((40, 40), (W - 40, 40), (40, H - 40), (W - 40, H - 40)):
        add(circle(cx, cy, 6.5, "#6d5333", stroke=INK, sw=1.2))
        add(circle(cx - 1.6, cy - 1.6, 2.0, "#c2a678"))
    for cx, cy in ((54, 64), (W - 54, 64), (54, H - 64), (W - 54, H - 64)):
        add(star(cx, cy, 8, INK))

    wanted_size = 100.0 * 620.0 / text_width("WANTED", 100, "Rye-400")
    add(txt(W / 2, 158, "WANTED", "disp", round(wanted_size, 1), INK, anchor="middle"))
    add(txt(W / 2, 209, "DEAD OR ALIVE", "slab", 40, INK, anchor="middle", ls=5))

    add(rect(286, 220, 328, 360, "none", stroke=INK, sw=3.2))
    add(rect(293, 227, 314, 346, "none", stroke=INK, sw=1.2))
    add('<image x="312" y="235" width="276" height="276" preserveAspectRatio="xMidYMid slice" href="data:image/jpeg;base64,%s"/>'
        % base64.b64encode(portrait_bytes).decode("ascii"))
    add(rect(312, 235, 276, 276, "none", stroke=INK, sw=1))
    name_size = min(38.0, 38.0 * 292.0 / max(text_width(DISPLAY_NAME, 38, "Bevan-400"), 1))
    add(txt(W / 2, 543, DISPLAY_NAME, "slab", round(name_size, 1), INK, anchor="middle"))
    alias_line = "ALIAS: " + ALIAS
    alias_line = fit_text(alias_line, 14, "BarlowCondensed-700", 292, ls=1.4)
    add(txt(W / 2, 566, alias_line, "cond", 14, INK, anchor="middle", ls=1.4, weight=700))

    add(txt(W / 2, 616, "FOR NOTORIOUS CONTRIBUTIONS & CODE CRIMES", "slab", 25, INK, anchor="middle"))
    reward_line = "REWARD $%s IN GREEN COMMITS" % "{:,}".format(reward)
    rsize = 34.0 * 780.0 / text_width(reward_line, 34, "Bevan-400")
    add(txt(W / 2, 656, reward_line, "slab", round(min(34.0, rsize), 1), INK, anchor="middle"))

    def ribbon(y, label):
        lw = text_width(label, 16, "Bevan-400") + len(label) * 1.5
        rw = lw + 44
        rx = W / 2 - rw / 2
        add(line(70, y, rx - 14, y, INK, 2.2))
        add(line(rx + rw + 14, y, W - 70, y, INK, 2.2))
        add(diamond(82, y, 4.5, INK))
        add(diamond(W - 82, y, 4.5, INK))
        add(rect(rx, y - 15, rw, 30, INK, rx=3))
        add(txt(W / 2, y + 5.6, label, "slab", 16, PAPER, anchor="middle", ls=1.5))

    ribbon(686, "MOST WANTED REPOSITORIES")

    for i, r in enumerate(top):
        col = i % 2
        row = i // 2
        cx = 70 + col * 388
        cy = 704 + row * 88
        add(rect(cx, cy, 372, 78, PAPER, stroke=INK, sw=1.6, rx=5, op=0.55))
        add(rect(cx + 12, cy + 14, 28, 28, "none", stroke=INK, sw=1.4, rx=5))
        add(star(cx + 26, cy + 28, 8.5, INK))
        name = fit_text(r["name"], 21, "BarlowCondensed-700", 232, ls=0.3)
        add(txt(cx + 50, cy + 33, name, "cond", 21, INK, weight=700, ls=0.3))
        add(star(cx + 372 - 62, cy + 25, 8, INK))
        add(txt(cx + 372 - 14, cy + 33, str(r["stars"]), "cond", 19, INK, anchor="end", weight=700))
        desc = fit_text(r["desc"] or "No description provided.", 15.5, "BarlowCondensed-600", 306)
        add(txt(cx + 50, cy + 58, desc, "cond", 15.5, INK2, weight=600))

    ribbon(894, "CONTRIBUTIONS & ACTIVITIES")

    py = 910
    add(rect(70, py, 760, 158, PAPER, stroke=INK, sw=1.6, rx=5, op=0.45))
    add(txt(84, py + 22, "COMMITS & TRAIL ACTIVITY", "cond", 13, INK, weight=700, ls=1.2))
    add(txt(816, py + 22, "LAST 365 DAYS ON THE RUN: %s CONTRIBUTIONS" % "{:,}".format(trail["total"]),
            "cond", 13, INK, anchor="end", weight=700, ls=1.2))

    weeks = trail["weeks"]
    cols = max(len(weeks), 1)
    cell = 9.6
    gap = (732.0 - cols * cell) / max(cols - 1, 1)
    if gap > 4.4:
        gap = 4.4
    gx = 84
    gy = py + 30
    for ci, days in enumerate(weeks):
        for day in days:
            d = dt.date.fromisoformat(day["date"])
            row = (d.weekday() + 1) % 7
            count = day["count"]
            if count == 0:
                lvl = 0
            elif count <= 2:
                lvl = 1
            elif count <= 5:
                lvl = 2
            elif count <= 9:
                lvl = 3
            else:
                lvl = 4
            add(rect(gx + ci * (cell + gap), gy + row * (cell + gap), cell, cell, GREEN[lvl], rx=1.5))

    legend_y = py + 144
    active_days = len([d for w in weeks for d in w if d["count"] > 0])
    items = [
        ("sq", GREEN[3], "{} COMMIT CONTRIBUTIONS".format("{:,}".format(trail["commits"]))),
        ("sq", GREEN[2], "{} ACTIVE DAYS".format(active_days)),
        ("star", INK, "{} STARS CAPTURED".format("{:,}".format(totals["stars"]))),
        ("sq", GREEN[1], "{} REPOSITORIES ON THE RUN".format(len(repos))),
    ]
    widths = []
    for kind, color, label in items:
        widths.append(16 + text_width(label, 13, "BarlowCondensed-600") + len(label) * 0.6)
    free = 732.0 - sum(widths)
    step = free / 3.0 if len(items) > 1 else 0
    lx = 84
    for (kind, color, label), w in zip(items, widths):
        if kind == "sq":
            add(rect(lx, legend_y - 10, 10, 10, color, stroke=INK, sw=0.8, rx=1.5))
        else:
            add(star(lx + 5, legend_y - 5, 6, INK))
        add(txt(lx + 16, legend_y, label, "cond", 13, INK, weight=600, ls=0.6))
        lx += w + step

    seen_label = "LAST SEEN: PUSHING TO MAIN ON "
    seen_date = fmt_date(p["lastPush"])
    lw1 = text_width(seen_label, 21, "Bevan-400")
    lw2 = text_width(seen_date, 23, "BarlowCondensed-700") + len(seen_date) * 1.2
    sx0 = W / 2 - (lw1 + lw2) / 2
    add(txt(sx0, 1104, seen_label, "slab", 21, INK))
    add(txt(sx0 + lw1, 1104, seen_date, "cond", 23, INK, weight=700, ls=1.2))
    add(txt(W / 2, 1140, "CONTACT: GITHUB.COM/" + p["login"].upper(), "slab", 26, INK, anchor="middle", ls=0.5))
    legal = "BY ORDER OF THE CODE SHERIFF"
    lw = text_width(legal, 13, "Bevan-400") + len(legal) * 1.5
    add(line(150, 1158, W / 2 - lw / 2 - 16, 1158, INK, 1.4))
    add(line(W / 2 + lw / 2 + 16, 1158, W - 150, 1158, INK, 1.4))
    add(txt(W / 2, 1163, legal, "slab", 13, INK, anchor="middle", ls=1.5))

    header = ('<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="%d" viewBox="0 0 %d %d" role="img" '
              'aria-label="%s">' % (W, H, W, H, esc("Wanted poster for " + p["login"] + " (" + p["name"] + ")")))
    style = "<style>" + font_css() + "</style>"
    title = "<title>%s</title>" % esc("WANTED — " + p["login"])
    return "\n".join([header, title, style] + parts + ["</svg>", ""])


def main():
    data = fetch_all()
    avatar_url = data.pop("_avatar_url", None)
    if not avatar_url:
        raise SystemExit("avatar URL missing from GitHub user payload")
    req = urllib.request.Request(avatar_url + ("&" if "?" in avatar_url else "?") + "s=560",
                                 headers={"User-Agent": "Mozilla/5.0"})
    try:
        portrait_raw = urllib.request.urlopen(req, timeout=40).read()
    except Exception:
        portrait_raw = b""
    if len(portrait_raw) < 12000:
        portrait_raw = (ASSETS / "avatar.jpg").read_bytes()
    portrait = make_portrait(portrait_raw)
    parchment = (ASSETS / "parchment.jpg").read_bytes()

    (ROOT / "data.json").write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    svg = build_svg(data, portrait, parchment)
    out = ASSETS / "wanted.svg"
    out.write_text(svg, encoding="utf-8")
    print("wrote assets/wanted.svg (%.0f KB)" % (out.stat().st_size / 1024.0))


if __name__ == "__main__":
    main()
