# A/B test plan

Two tests, one at a time, run on the coded prototype — not on live traffic, because
there is no live traffic.

This runs **after** `docs/usability-test-plan.md`, not alongside it. That plan is where
comprehension problems and real bugs get caught and fixed; running the A/B test on an
unfixed prototype just measures the same confusion twice, under two different screens.

## What is being tested

### Test 1 — Artist search

How a listener gets to an artist page.

| | Variant A | Variant B |
|---|---|---|
| Search screen opens on | Genre tiles and mood chips, search field secondary | Search field first, chips below |

**Measure:** share of sessions that reach an artist page; number of taps to get there;
share that uses Spin instead.

### Test 2 — Community tab

What a listener sees when the community tab opens.

| | Variant A | Variant B |
|---|---|---|
| Community opens on | The public feed of videos and gigs | "My communities" list |

**Measure:** share entering a community; share opening the post composer; share saving
a gig to their calendar.

Test 1 runs in week one, Test 2 in week two. Running both at once on this sample size
makes neither readable.

## How assignment works

**Assignment is randomised within each channel, never by channel.** One link. A cookie
assigns 50/50 on first visit and persists. A `?src=` parameter on the link tags where
the person came from, for segmentation only — it never decides the variant.

Assigning Reddit to A and the Kingston society to B would measure the difference
between Reddit users and Kingston students, not the difference between the designs.

Stack: Next.js `middleware.ts` sets the `exp` cookie, PostHog records the variant on
every event via `posthog.register({ variant, active_test, src })`.

(Firebase Remote Config also supports web A/B tests, but open issue
`firebase-js-sdk#10468`, raised 11 Oct 2026, means web goal events are not attributed
back to variants. PostHog avoids that and is already in the stack.)

## Events to capture

1. `session_start` — with variant and src
2. `onboarding_complete` — moods chosen
3. `artist_page_view` — and which route got them there
4. `community_enter`
5. `composer_open`
6. `gig_save`
7. `exit_survey` — one question, in-app

## Recruiting

| Channel | Approximate reach |
|---|---|
| Reddit — r/indieheads, r/UKmusic, r/emergingmusicians, relevant city subs | one post, following the rules of each sub |
| Indie/DIY music Discords and forums (Bandcamp community spaces, genre-specific servers) | mods asked first; smaller and stricter about outside links than Reddit |
| Kingston band and music societies, Kingston Hill campus | supplementary only, kept small so the sample doesn't skew back toward students, per the `docs/research.md` caveat on the n=37 survey |

The target is 40+ completed sessions per test, primarily from Reddit and indie-music
communities — the same pool `docs/usability-test-plan.md` recruits from, so the two
samples stay comparable. The same single link is posted everywhere.

## The honest caveat

40 sessions split across two arms is **directional, not conclusive**. Detecting a 10
percentage-point lift on a 40% baseline at conventional power needs roughly 400 per
arm. This gets reported as "variant B looked better on this small sample," with the
usability sessions left to explain *why* — that is where the actual insight comes from.
