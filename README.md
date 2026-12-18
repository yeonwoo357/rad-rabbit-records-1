<p align="center">
  <img src="lockup.png" width="260" alt="Rad Rabbit Records">
</p>

<h1 align="center">Rad Rabbit Records</h1>
<p align="center"><b>A discovery app for independent and emerging artists — found, not pushed.</b></p>

<p align="center">
  Final-year Design &amp; Marketing project · Kingston School of Art · 2026/27
  <br>
  6-person team project — this repo covers the UX/UI design and front-end prototype
  <br>
  <a href="https://rad-rabbit-records.netlify.app">Live prototype</a> ·
  <a href="#try-it-yourself">Run it locally</a>
</p>

---

## The one rule

> **Visibility is never for sale and never ranked by popularity.**
>
> No ads, no sponsored placement, no promoted posts, no pay-to-rank, no editorial
> slots for money. Paid artist tiers sell tools, data and capacity — never reach.

Everything below exists to test that one idea, not to prove it. Nobody — not this
project, not the platforms reviewed while researching it — has measured whether
mood- or community-led discovery produces fairer exposure. That is the honest
framing: a test, not a solved problem.

## The problem

| Claim | Figure | Source |
|---|---|---|
| Exposure is concentrated | Over 60% of UK streams went to the top 0.4% of artists | CMA, 29 Nov 2022 |
| Streaming alone rarely pays | ~1m UK streams/month needed for a living; under 0.4% of artists reach it | IPO-commissioned research, 2021 |
| Supply has outrun attention | ~106,000 tracks delivered to DSPs a day in 2025; 88% got under 1,000 plays that year | Luminate 2025 year-end, via Hypebot |
| The live circuit is thin | 53% of grassroots venues made no profit in 2025; 175 UK towns get no regular touring shows | Music Venue Trust annual report, Jan 2026 |

Our own survey (Google Form, n=37, distributed through Kingston networks —
**76% students, directional only, not representative**) pointed the same way:

| Finding | Share |
|---|---|
| Recommendations feel repetitive | 49% |
| Lost track of a small artist they liked | 59% |
| Listen only — never post or join a community | 43% |
| Already belong to a fan community | 24% |
| Prefer a free tier with a paid option | 65% |
| Would pay under £4/month | 59% |

The last two numbers shaped the whole product: the free tier has to be genuinely
usable, and the community tab can't be the only way to get value out of the app.

## The idea

Three things carry the whole product:

1. **Moods, not charts.** A listener picks moods at sign-up. Home is built from them.
2. **Spin.** One artist at a time, picked at random from the listener's moods — not
   the most popular one, not the one that paid.
3. **Communities.** Each artist has one: videos, gigs, the people who were at the
   last show. Reading is open; posting is for members.

> Our **Rad Rabbit Records** helps **indie music fans and artists** who want
> **fresh, independent talent and a sustainable fan community**, by **randomising
> music discovery** and giving them **a space to build their own communities.**

## Who it's for

| | Main target | Sub target | Potential partner |
|---|---|---|---|
| **Segment** | Listeners / fans of indie music | New or unknown indie artists | Indie labels, music IP buyers |
| **Why** | Current streaming subscribers tired of repetitive algorithms and mainstream-skewed recommendations | Artists who struggle to stand out on major platforms, overshadowed by labels and mainstream acts | Low-cost, high-margin access to emerging catalogue |

**Persona — the indie music fan.** Listener, main target, 43% of the survey.

> *"I find great small artists, then lose them. I'd join their scene if I knew how."*

| Pain points | Goals |
|---|---|
| Recommendations feel repetitive (49%) | Find the artists the algorithm never shows |
| Lost track of a small artist they liked (59%) | Keep the ones they find, in one place |
| No small first step into a community | Join in without having to write a post |
| Can't hear a track before deciding to follow | — |

## A visual tour

Screens below are from the [live build](https://rad-rabbit-records.netlify.app) — the
version that came out the other side of the usability round in **Process**, below.
The dark, single-file prototype in this repo (`index.html`) is the earlier build those
tests actually ran against; it stays here unchanged because the point of including it
is the working source, not a redesign that matches the final visuals pixel for pixel.

<table>
<tr>
<td align="center"><img src="docs/screenshots/01-splash.jpg" width="190"><br><sub>Splash</sub></td>
<td align="center"><img src="docs/screenshots/03-moods.jpg" width="190"><br><sub>Pick your moods</sub></td>
<td align="center"><img src="docs/screenshots/04-home.jpg" width="190"><br><sub>Home</sub></td>
<td align="center"><img src="docs/screenshots/05-spin.jpg" width="190"><br><sub>Spin</sub></td>
</tr>
<tr>
<td align="center"><img src="docs/screenshots/06-search.jpg" width="190"><br><sub>Genre page</sub></td>
<td align="center"><img src="docs/screenshots/07-artist.jpg" width="190"><br><sub>Artist page</sub></td>
<td align="center"><img src="docs/screenshots/08-community.jpg" width="190"><br><sub>Community meet-ups</sub></td>
<td align="center"><img src="docs/screenshots/09-gigs.jpg" width="190"><br><sub>Gigs</sub></td>
</tr>
</table>

Every artist, track, gig and quote shown is invented for the prototype — none of it
names or depicts a real musician.

## How it works — service blueprint

| | Discover | Listen | Join in | Meet up |
|---|---|---|---|---|
| **Touchpoint** | Moods · Home · Search | Spin · Artist page · Player | Community · Chat | Meet-ups · Gigs · Calendar |
| **Listener does** | Picks 3 moods, browses Home | Spins, plays, follows the artist | Joins, posts, chats with fans | Joins or hosts a meet-up, saves a gig |
| **Artist does** | Sets up page, bio and moods | Uploads tracks | Posts news and videos | Lists gigs, hosts listening parties |
| **App shows** | Home built from moods only | One random artist per spin | Feeds and group chats, no DMs to artists | Spots left, who's going, gig reminders |
| **Ranked by** | Mood matching — never by plays | Random draw from the mood pool | Moderation of public posts | Gig alerts to community members |

## Design system

This repo's prototype is dark-only by deliberate choice — one visual world, so there
is no light theme to keep in step. Archivo (400–900) for everything, DM Mono for
labels, counts and timestamps. The live build moved to a light-first theme with a
dark-mode toggle after testing; the tokens below describe the code in this repo.

| Token | Value | Use |
|---|---|---|
| `--red` | `#a91f23` | Primary actions, live state, logo |
| `--orange` | `#f4a352` | Accent, selected state, progress |
| `--cream` | `#f4d4b8` | Body text, segmented-control fill |
| `--blue` | `#368ec1` | Secondary accent, hashtags |
| `--black` | `#0b0a0a` | App background |
| `--surface` / `--raised` | `#15110f` / `#1f1917` | Cards, inputs |

Full token list, components and the layout rules that are load-bearing:
[`docs/design-system.md`](docs/design-system.md).

## Process

```
survey (n=37) + evidence review
        │
        ▼
target segments + persona
        │
        ▼
service blueprint  ──►  clickable prototype (this repo)
        │                       │
        ▼                       ▼
Reddit-recruited usability test ◄┘
        │
        ▼
A/B test plan (not yet run)
```

**Usability testing.** Recruited through Reddit (r/indieheads, r/UKmusic and
similar) — see [`docs/reddit-recruitment-plan.md`](docs/reddit-recruitment-plan.md) for
the recruiting post — and run against a self-hosted build that posts results straight
to a Google Form; see [`usability-test/README.md`](usability-test/README.md) for how
that was wired up. 13 sessions received, 11 included (2 tapped "Done" on a task
without touching it, so their timings are unreliable), two tasks each:

| Task | Result | What a tester said |
|---|---|---|
| Find one artist in a genre | 10 of 11 completed it, median 11.5s. 5 of 11 skipped the genre step and went straight to an artist from Home — a route the task didn't expect, not a failure | *"I completed this task quickly because I had already seen the Saved artists section in the previous task."* |
| Join a community, save a gig, find it in "my calendar" | Only 7 of 11 reached "my calendar" (2 gave up); 8 of 11 looked in Profile for it first; slowest single step took 95s | *"I thought the calendar was in my profile, so it took me a while to find it."* |

**My calendar is the one real failure point** — lowest completion, slowest and
most-tapped step, most people looked for it in the wrong place, and it was the
most-cited problem in both the feature-choice question and the comments. The
next build's dedicated meet-ups feed — with its own tab, not buried in a
sidebar — is a direct response. Self-reported ease scores (1–7) didn't line up
with actual completion: several fast sessions were rated "very difficult" and
several failures "easy", so they're reported here only as a caveat, not a metric.

Full plan and task list: [`docs/usability-test-plan.md`](docs/usability-test-plan.md).
Raw (anonymised) sessions and the script that recomputes the numbers above:
[`analysis/usability_analysis.py`](analysis/usability_analysis.py).

**A/B test, planned but not run.** Two questions, one at a time: which route gets a
listener to an artist page fastest (Spin vs. Search vs. the Home mood row), and what
a listener should see first on opening Community (public feed vs. "my communities").
Full plan, including why 40 sessions per arm is directional and not conclusive:
[`docs/ab-test-plan.md`](docs/ab-test-plan.md).

## Business model (designed, not built)

No advertising, no paid promotion, anywhere — the moment visibility can be bought,
the product's claim is false. So the subscriptions sell tools and convenience, never
reach:

> Search ranking · odds of being picked by Spin · feed position · editorial picks ·
> placement in community recommendations — **none of these change with a paid tier.
> Ever.**

Listener tiers (free / £2.99 / £6.99) split 70% of a paid listener's fee across the
artists *that listener actually played* — not pooled platform-wide, which is exactly
the mechanic that concentrates streams onto the top 0.4% today. Artist tiers
(free / £6 / £15) sell upload capacity, video posts, audience data and lower
marketplace fees. Full tier breakdown and the three weaknesses named up front:
[`docs/subscription-model.md`](docs/subscription-model.md).

## Built vs. not built

**Built and tested:** login, listener/artist role, mood picking, 3-page how-to, home
(both roles), Spin, search, artist page, community tab, artist community, gigs,
profile, profile editing, player with real shuffle.

**Not built:** real audio (playback is simulated — a timer animates a progress bar,
and the player says so), real accounts, payments, the subscription tiers above, the
A/B variants, uploads, moderation, notifications.

## Try it yourself

One file, no build step, no dependencies.

```bash
git clone https://github.com/yeonwoo357/rad-rabbit-records-1.git
cd rad-rabbit-records-1
npm run dev     # npx serve . — or just double-click index.html
```

A run moves: splash → create account or log in (any email, any 6-character
password, or **Continue as guest**) → three how-to pages → listener or artist role →
at least three moods → the app. Progress is kept in `localStorage`, so a
refresh resumes from the same point; **Restart** under the phone (desktop only)
clears it.

## Documentation

| File | What it holds |
|---|---|
| [`docs/product.md`](docs/product.md) | What the app is, who for, what it deliberately is not |
| [`docs/research.md`](docs/research.md) | The evidence, the survey, and what is *not* evidenced |
| [`docs/user-flow.md`](docs/user-flow.md) | The listener flow, screen by screen |
| [`docs/design-system.md`](docs/design-system.md) | Palette, type, components, layout rules |
| [`docs/subscription-model.md`](docs/subscription-model.md) | Listener and artist tiers, where the money goes |
| [`docs/ab-test-plan.md`](docs/ab-test-plan.md) | The two planned tests, metrics, assignment |
| [`docs/usability-test-plan.md`](docs/usability-test-plan.md) | Sessions, tasks, what was measured |
| [`docs/reddit-recruitment-plan.md`](docs/reddit-recruitment-plan.md) | How participants were recruited |
| [`docs/screener-form.md`](docs/screener-form.md) | The screener used to qualify testers |
| [`analysis/`](analysis/) | Python script that recomputes the usability-test figures from the raw session export |

## Stack

Single `index.html` — markup, one `<style>` block, one vanilla-JS IIFE. No
framework, no bundler, no build step: it opens anywhere and is edited without a
toolchain. State lives in one object, persisted to `localStorage`.

---

<sub>Built by <a href="https://github.com/yeonwoo357">@yeonwoo357</a>. All
artists, covers, gigs and quotes are invented for this prototype.</sub>
