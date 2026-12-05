# Reddit recruitment plan

How the screener (`docs/screener-form.md`) actually gets posted to Reddit
without getting auto-removed or banned. Feeds recruiting for both
`docs/usability-test-plan.md` and, later, `docs/ab-test-plan.md`.

**Everything below about a specific subreddit's rules was checked by search on
2026-11-07; several sources were third-party mirrors, not the live sidebar,
and subreddit rules change often and get enforced inconsistently by mods.**
Every rule below is "last known," not current fact. Before posting anywhere,
that sub's current sidebar/wiki is worth re-checking directly, along with the
last ~20 posts to see what mods are actually removing that week — that tells
more than any rules page.

## The one real risk

Most relevant subreddits don't ban research outright, but several ban using
the main feed as free recruitment, and all of them auto-remove posts from
accounts that look like they exist only to drop a link. Getting removed
doesn't just lose that post — in some subs it gets the account shadow-banned
sub-wide. So the plan here comes down to: **ask before posting, use the
channel each sub actually wants this in, and never make the post the first
touch that account has with the sub.**

## Per-subreddit plan

| Subreddit | Known policy (as of the check above) | Plan |
|---|---|---|
| r/SampleSize | Built for exactly this. Flair is mandatory (e.g. "Academic"), title must name the topic and end with the target demographic in parentheses, e.g. `(Music listeners 16+, Student Research)`. No repost within 24h. | Safest channel — posted here first, normally. But it's general-population, not indie-music-specific, so a wide range of listeners should be expected, not all a good screener fit. Good for volume, not for targeting. |
| r/WeAreTheMusicMakers | Explicitly says the sub "is not to be used as a free focus group for market or academic research." Promotion/research belongs in the weekly promotion or feedback thread, never the main feed. Bans are handed out for this. | **No standalone post here.** The mods get modmailed first, with the screener linked, asking whether/where they'd allow it (the weekly thread, most likely). Only their answer decides what happens next. |
| r/indieheads | No sub-specific research rule found; general policy allows musicians to post original work under "Original" flair. Survey/research policy unclear from what's findable. | Mods get modmailed before posting — the direct question is "is a link to a short screener for a university usability study okay here, and if so where/how." No guessing; this sub is strict about what it removes. |
| r/UKmusic | No sub-specific rule found either way. | Same as r/indieheads — modmail first. |
| r/emergingmusicians (and similar niche subs) | Likely smaller and more lenient, but unverified. | Sidebar checked, then modmail first anyway; smaller subs often have one active mod who'll just answer. |
| Indie/DIY Discords and forums (`docs/usability-test-plan.md`) | Not Reddit, no Reddit-wide norm applies. | The server's mods/admins get asked directly before posting, same principle. |

A general Reddit norm worth keeping in mind everywhere, including subs with no
explicit research rule: self-promotional or external links should be a small
fraction of what an account posts (commonly cited as roughly one promotional
post per nine or ten regular ones). An account whose first-ever post or
comment anywhere is a research link reads as spam to both automod and humans.

## Before posting anywhere

1. **An account with some history** — existing karma and a few weeks/months of
   age, not a fresh throwaway. Several subs' automod silently removes links
   from new/low-karma accounts with no visible message.
2. **A modmail to every sub without a clear "yes, research is fine" rule** —
   r/indieheads, r/UKmusic, r/emergingmusicians, and any Discord. Short,
   honest message: who's asking, what the study is, a link to the screener,
   and a question about where/how they'd want it posted. The answer comes
   before posting, not after.
3. **For r/WeAreTheMusicMakers specifically**, no standalone post gets
   drafted at all — modmail comes first, and the post follows their answer.
4. **For r/SampleSize**, the flair + title-demographic format is followed
   exactly; it's the one sub here where the rules are concrete and checkable
   in advance.

## Sequencing

One subreddit a day, not all at once. A burst of the same link across
several subs on the same day is exactly the pattern spam-filters and mods
watch for, even when every individual post is legitimate. Posting is staggered
over the first week of recruiting, with at least a day between posts to see
how each one lands before the next.

Suggested order: r/SampleSize first (lowest risk, immediate signal on whether
the screener copy itself is clear), with the others modmailed in parallel
while that's live, then each remaining sub posted as its mods respond, in
whatever order they answer.

## Post copy

Plain tone, matching `CLAUDE.md`'s rule for this project: specific, no
marketing voice. The bracketed demographic tag is adjusted per sub (required
for r/SampleSize, optional elsewhere).

**Title**
> Testing a prototype music discovery app that doesn't rank by plays or charts — 15 min, student project (Music listeners 18+)

**Body**
> I'm a final-year Design Marketing student at Kingston School of Art. I built
> a prototype app for finding independent/emerging artists — discovery runs on
> mood and community, not play counts or paid placement, and there's no way to
> pay to be seen in it.
>
> I'm looking for people to try it and talk me through what works and what
> doesn't, on a ~30-minute video call. No real audio or accounts in the
> prototype yet — this is about the interface, not a finished product.
>
> If you're interested, there's a short form here to see if you're a fit:
> [screener link]. Not everyone who fills it in will be contacted — I'm after
> a small, specific group, not a mass survey.
>
> Happy to answer questions in the comments.

Comments stay within what's stated above — if someone asks whether the
no-ranking claim is proven, the honest answer is no: this prototype is the
test of that idea, not evidence it works (see `docs/research.md`). That gets
said plainly rather than oversold, since overselling in the recruiting post
would undermine the same study it's recruiting for.

## Modmail drafts

One of these gets sent before posting to any sub that doesn't have a clear
"research is fine" rule, with the bracketed parts filled in. Short is better —
mods get a lot of modmail, and a long pitch reads as trying to talk them into
it.

**Generic (r/indieheads, r/UKmusic, r/emergingmusicians, and similar)**

> Subject: Student research post — okay to post here?
>
> Hi — I'm a final-year Design Marketing student at Kingston School of Art.
> I've built a prototype music discovery app (indie/emerging artists, no
> charts or play-count ranking) and I'm recruiting a small number of people
> for short usability sessions, mostly to make sure real listeners can
> actually use the thing before I do a bigger A/B test on it.
>
> I'd like to post a short screener form (here: [screener link]) to see if
> this sub is okay with that, and if so, is there a specific thread, flair,
> or format you'd want it in, or is a standalone post fine? Happy to send the
> exact text first if that's easier for you to review.
>
> Thanks for your time either way.

**r/WeAreTheMusicMakers (references their stated rule directly)**

> Subject: Research recruitment — where does this belong here?
>
> Hi — I saw the sub's rule that WATMM isn't to be used as a free focus group
> for market/academic research, which is exactly why I'm asking first instead
> of just posting.
>
> I'm a final-year Design Marketing student at Kingston School of Art,
> recruiting a few people for short usability sessions on a prototype indie
> music discovery app (no play-count ranking, no paid placement). Is this
> something that'd be okay in the weekly promotion or feedback thread, or is
> it out of scope for the sub entirely? Either answer's fine, just don't want
> to post somewhere it isn't wanted.
>
> Screener, if useful for context: [screener link]

**Indie/DIY Discord or forum mods**

> Hi — I'm a final-year Design Marketing student at Kingston School of Art.
> I've built a prototype indie-music discovery app and I'm looking for a
> handful of people to try it and give feedback on a short call. Would it be
> okay to post a short screener link ([screener link]) somewhere in the
> server, and if so, is there a channel you'd rather I used? No pressure
> either way — happy to skip it if it's not a fit for the community.

## After posting

- Comments get a reply within the first few hours — a post that gets a
  question and no reply looks abandoned and gets buried.
- Which sub each respondent came from is logged using the "Where did you see
  this?" field already in `docs/screener-form.md` — that shows which channel
  is actually worth the effort next time.
- A removed post doesn't get resubmitted blind — a modmail asking why comes
  first, with the next step (adjust and retry, or drop that channel) decided
  from the answer.
