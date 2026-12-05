# Design system

Dark only, by choice. The app commits to one visual world — red on near-black, heavy
grotesque type, flat generated artwork — so there is no light theme to keep in step.

## Colour

Defined as custom properties on `:root` in `index.html`.

| Token | Value | Used for |
|---|---|---|
| `--red` | `#a91f23` | Primary buttons, live state, the logo |
| `--orange` | `#f4a352` | Accent, selected chips, progress, active tab |
| `--cream` | `#f4d4b8` | Body text, segmented-control fill |
| `--blue` | `#368ec1` | Secondary accent, hashtags |
| `--black` | `#0b0a0a` | App background |
| `--surface` | `#15110f` | Cards, inputs |
| `--raised` | `#1f1917` | Mini player, inner fields, drawer items |
| `--line` | `#352b27` | Borders and dividers |
| `--muted` | `#9b8577` | Secondary text |

Community screens carry a `cui` class that adds a second layer: `--accent` (orange),
`--hi` (blue), `--live` (red), `--s2` (`#231d1a`). Community components are styled
through those, not through the base tokens, so the tab can be retuned on its own.

## Type

Archivo for everything, DM Mono for labels, counts, timestamps and metadata. Both from
Google Fonts, with a real fallback stack.

| Role | Size | Weight | Notes |
|---|---|---|---|
| Display heading | 34–52px | 900 | `letter-spacing: -.035em`, `text-wrap: balance` |
| Section heading | 18–32px | 900 | `-.03em` |
| Body | 14–16px | 400–600 | 1.5 line height |
| Kicker / label | 10–12px | DM Mono | `.1em` tracking, uppercase |

## Artwork

There are no image files for album art. `coverCss(i)` returns a CSS gradient built from
`PAIRS`, deterministic per artist index, in four variants (radial, striped, conic,
split). This is a copyright decision as much as a visual one: no real covers, no press
photographs, no real artist names.

Avatars reuse the same function. The circular "vinyl" variant adds a centre hole via
`.cov.circle::after`; `.cov.plain` removes it for avatars.

## Components

| Class | What it is |
|---|---|
| `.btn` | Full-width pill button: `.primary` red, `.sun` orange, `.ghostline` outlined |
| `.chip` | Pill toggle. `aria-pressed="true"` fills it |
| `.card` | Surface panel, 18px radius, 1px border |
| `.row` | Icon or cover, title and subtitle, trailing control |
| `.cui .post` | Community video card: who, media, caption, actions, top reply |
| `.cui .gig` | Gig card: date block (or LIVE/Now), details, going count, actions |
| `.seg` | Segmented control |
| `.badge` | Small status pill; `.on` fills it red |
| `#drawer` | Right-hand sidebar, toggled by `drawer-open` on `#device` |

## Layout rules that are load-bearing

- `.screen > * { flex: none }` — without it, horizontal scroll rows collapse.
- `#stage` needs `height: 100%` at phone width or the device grid collapses.
- Side gutter is 20px on screens, 16px inside the community body.
- The phone frame is `min(420px, 100%)` wide; under 480px it goes full-bleed.

## Tone of the copy

Plain and specific. "Found, not pushed", not "Discover your next favourite artist".
Numbers where there are numbers. No exclamation marks, no marketing voice, and the
player says outright that playback is simulated.
