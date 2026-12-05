# Rad Rabbit Records

A music discovery app for independent and emerging artists, and for the people who
want to find them before anything else does. Final-year Design Marketing project,
Kingston School of Art, 2026/27.

Positioning: **found, not pushed**. Discovery runs on the moods a listener picks and
on the communities they sit in — never on play counts, charts or paid placement.

## The one rule that must not break

**Visibility is never for sale and never ranked by popularity.**

No ads, no sponsored placement, no promoted posts, no pay-to-rank, no editorial slots
for money. Paid artist tiers sell tools, data and capacity only. A change that would
let money or play counts decide who gets seen is the wrong change, flagged rather than
built.

This is not a style preference. It is the product's reason to exist (see
`docs/research.md`: 60% of UK streams go to the top 0.4% of artists) and it is what the
A/B test measures.

## What is in here

```
index.html      the whole prototype — one self-contained file, no build, no dependencies
mark.png        logo mark (transparent)
lockup.png      logo + wordmark (transparent), used on the splash screen
docs/           research, personas, flow, design system, pricing, A/B test plan
```

## Running it

`index.html` opens directly in a browser. `npm run dev` runs a local server
(`npx serve .`), useful only once a feature needs `http://`.

There is no build step and no package to install. That stays true unless it's agreed
otherwise: the point of one file is that a tester can open it anywhere, and a designer
can edit it without a toolchain.

## How the code is organised

`index.html` is, in order: `<title>` and meta, one `<style>` block, the markup shell,
and one IIFE `<script>` holding everything else.

**State.** A single object `S` (line ~465). Persisted to `localStorage` under the key
`rrr.v1` by `save()` / `load()` — both wrapped in try/catch, and the app renders
correctly when storage is empty or throws.

**Screens.** Every screen is a `<section class="screen" id="s-NAME">` inside `#screens`,
absolutely positioned, shown by toggling the `hidden` attribute. One render function per
screen, named `vName(el)`, which sets `el.innerHTML`. `go(name)` switches screens and
pushes to the in-memory `history` array; `back()` pops it.

**A new screen needs four edits.** Missing one means it silently does nothing:
1. a `<section class="screen" id="s-NAME" hidden></section>` in the markup
2. the name in `SCREENS`
3. `NAME: vName` in the map inside `render()`
4. the name in the chrome list inside `go()`, if the tab bar and mini player are meant to show

**Events.** One delegated `click` listener with a long `closest()` selector, then a chain
of `if (d.something)` branches. A new `data-*` attribute belongs in both the selector
string and the handler chain. The same pattern applies to `input` and `keydown`.

**Covers.** There are no album-art image files. `coverCss(i)` builds a deterministic CSS
gradient per artist from `PAIRS`. That's deliberate: real covers and press photos are
other people's copyright, and the app is a prototype. Real artwork, real artist names,
and photographs of real musicians stay out of it.

**Icons.** The `ICON` map of SVG path data plus `svg(name, size)`. New icons go there,
stroke-based, on a 24×24 viewBox.

**Community tab.** The screens `community`, `acom`, `gigs` and `csearch` carry an extra
`cui` class, which scopes a second layer of tokens (`--accent`, `--hi`, `--live`, `--s2`)
and the feed / gig-card / sidebar styles. The sidebar is `#drawer` + `#scrim`, siblings of
`#screens`, toggled by the `drawer-open` class on `#device`.

## Design tokens

Core palette, defined on `:root`:

| token | value | use |
|---|---|---|
| `--red` | `#a91f23` | primary actions, live state, logo |
| `--orange` | `#f4a352` | accent, selected state, progress |
| `--cream` | `#f4d4b8` | body text, segmented control fill |
| `--blue` | `#368ec1` | secondary accent, hashtags |
| `--black` | `#0b0a0a` | app background |
| `--surface` / `--raised` | `#15110f` / `#1f1917` | cards, inputs |

Type: Archivo (400–900) for everything, DM Mono for labels, counts and timestamps.
Display headings are 900 weight with tight negative tracking. The app is dark-only by
deliberate choice — it commits to one visual world, so there is no light theme to keep in
step.

## Gotchas already paid for

- `.screen>*{flex:none}` is load-bearing. Without it, horizontal scroll rows get squashed
  to nothing by the flex column.
- `#stage` needs an explicit `height:100%` at phone width, or `#device`'s grid rows
  collapse and every screen renders at zero height.
- Playback is **simulated** — a timer advances a progress bar. There is no audio, and the
  player says so, without being faked more convincingly than that.
- Shuffle is real: it reorders the queue with Fisher–Yates and restores track order when
  switched off, and stays that way.

## Status

Built and tested: login, listener/artist role, mood picking, 3-page how-to, home (both
roles), Spin, search, artist page, community tab, artist community, gigs, profile, profile
editing, player with shuffle.

Not built: real audio, real accounts, payments, the subscription tiers in
`docs/subscription-model.md`, the A/B variants in `docs/ab-test-plan.md`.

## Working on this project

- The tone of the copy stays plain and specific, with no marketing voice — "Found, not
  pushed", not "Discover your next favourite artist".
- Artists are invented only, with UK and Korean scene detail. The 12 in `ARTISTS` are fiction.
- Research quoted elsewhere uses the numbers in `docs/research.md`, with their caveats
  attached. The survey is n=37 and 76% students — directional, not representative.
