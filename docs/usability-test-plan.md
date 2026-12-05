# Usability test plan — Reddit / indie-music sample

This is the qualitative half of testing. The quantitative half is
`docs/ab-test-plan.md`; read that one alongside this, because the sequencing
matters: **usability first, A/B second**. Running the A/B test before fixing
whatever usability testing turns up means both tests measure the same bugs
instead of measuring the design decisions they're meant to measure.

This plan also exists to fix a specific weakness flagged in `docs/research.md`:
our only data on real users so far is the n=37 survey, which is 76% Kingston
students. Recruiting usability testers from Reddit and indie-music communities
instead gets us people who are actually the target user — listeners already
following small/unsigned artists — not people who answered a survey because
they know the researcher.

## What this test can and cannot tell us

Same rule as everywhere else in this project (`docs/research.md`): the problem
is evidenced, the solution is not. Usability testing can tell us whether
people *understand* "found, not pushed," whether they *trust* it, and where
the interface breaks that intent by accident. It cannot tell us whether
mood/community-based discovery actually produces fairer exposure for artists —
nothing short of a real deployment with real artists could. Don't write up
findings as if it proves the premise works; write them up as "testers did/
didn't understand X" and "testers got stuck at Y."

## Goals

1. Does a stranger — not briefed, not a design student — understand what the
   app is for inside the first few screens, without being told?
2. Does anyone read Spin, mood-matched Home, or the artist page as "this is
   what's popular" rather than "this is picked for your mood, at random"? If
   so, the core positioning is failing silently and that's a critical finding,
   not a minor one — see the one rule in `CLAUDE.md`.
3. Where do people actually get stuck, mis-tap, or give up, independent of
   what we assumed when we built it?
4. Do testers distinguish artist subscriptions (tools/data) from "paying to be
   seen"? If anyone describes a paid tier as a way to get more plays or a
   better spot, that's a positioning failure worth fixing in copy before it
   ships, per `docs/subscription-model.md`.

## Format

Moderated, remote, one-on-one, ~30 minutes, screen-share + think-aloud,
recorded with consent (audio + screen; no camera needed). Moderator follows a
script but can probe ("what did you expect to happen there?") rather than
reading it verbatim.

Remote because the sample is Reddit/indie-community, not campus — nobody is
walking into a room. Use whatever the tester already has (Discord call,
Zoom, Google Meet); don't make the tool a barrier.

## Participants

Target n = 6–8. This is qualitative research, not the A/B test — six to eight
sessions is normally enough to see the same friction points repeat, and
going much bigger than that mostly adds moderator hours, not new findings.

**Screener (short form, before booking a slot):**
- Listens to music most days
- Has, in the past year, actively followed, saved, or gone to see an artist
  with under ~50k monthly listeners (this is the "found, not pushed" user —
  without this, we're testing with people who don't have the itch the app
  scratches)
- Not a UX/product designer or researcher by trade (avoids expert bias
  reading the interface more charitably/critically than a normal user would)
- Comfortable on a 30-min voice/video call
- Phone or laptop with a modern browser (the prototype is one HTML file,
  works anywhere, no install)

Keep one slot open for an **artist-role tester** specifically — someone who
posts music under ~10k monthly listeners — since the role completely changes
Home and adds the community composer flow, and the existing n=37 survey has
no artist respondents at all.

Small incentive if the budget allows (a £10 gift card or a prize-draw entry
across testers) — never frame it as payment for a specific opinion, just for
the time.

## Recruiting channels

Pull from the same pool the A/B test will use later, so the two samples are
comparable — see the honest caveat on that in `docs/ab-test-plan.md`.

| Channel | Notes |
|---|---|
| Reddit — r/indieheads, r/UKmusic, r/emergingmusicians, r/WeAreTheMusicMakers (for artist-role testers), relevant city subs | One post per sub, read that sub's self-promotion/research rules first, be upfront it's a student prototype with no real audio or accounts |
| Indie/DIY music Discords and forums (Bandcamp community spaces, genre-specific servers matching the fictional genres in `ARTISTS`) | Ask mods before posting; these communities are smaller and stricter about outside recruitment than Reddit |
| Kingston band/music societies | Supplementary only, not primary — keep this group small so the sample doesn't drift back toward "76% students" |

Post the screener link, not the test itself. Never post a link that skips the
screen and drops people straight into a recorded session.

## Tasks

Each task maps to a real screen/flow in `index.html` (see `docs/user-flow.md`
for the full map). Give the goal, not the steps — if a tester asks "how do I
do that," note it as friction, don't answer it mid-task.

1. **Onboarding.** "Set up the app as a new listener." (splash → auth or
   guest → how-it-works → role → moods → home). Watch for: do they read the
   how-it-works pages, or skip them and figure it out later anyway; do they
   understand why they're picking moods, not genres or artists.
2. **Spin.** "Find an artist you've never heard of and start playing
   something of theirs." Watch for: do they understand the result is random
   within their moods, not a recommendation ranked by anything.
3. **Search.** "Find an artist using a mood or genre, not by typing a name."
   Then: "Now find one by name." Watch for: which they reach for first,
   whether the chip/tile layout is discoverable.
4. **Community.** "Find this artist's community and see what their fans are
   posting." Then, only if they're logged in as a member: "Try posting
   something." Watch for: do they understand reading is open but posting
   needs membership; do they ever describe the feed as ranked by popularity.
5. **Gigs.** "Save a gig to your calendar." Watch for whether they find Gigs
   from the Community tab or expect it somewhere else (e.g. Home).
6. **Profile.** "Change one of your moods." Watch for whether they realize
   this changes what Home and Spin show them.

End with a **role-reversal question**, not a task: "If you were going to pay
for something in this app, what would you expect to be paying for?" This is
the direct check on whether subscription tiers read as "buying visibility" —
if anyone says plays, ranking, or a better spot, write that down verbatim.

## Post-task and post-session questions

After each task: one quick rating ("How easy was that, 1–5?") plus "what did
you expect to happen?" if it didn't go smoothly. Don't interrupt the
think-aloud to ask it — wait for the task to end.

After the full session:
- "In your own words, what is this app for?" (the comprehension check for
  "found, not pushed" — don't lead with the phrase, see if they arrive near it
  unprompted)
- "Did anything feel like it was showing you what's popular, rather than what
  matches your mood?"
- "Would you pay for anything here? What, and why?"
- Open: anything confusing, anything you expected and didn't get.

## What to capture

- Per task: success / success-with-help / failure, rough time, number of
  wrong taps or backtracks
- Verbatim quotes for the comprehension and positioning questions — these
  matter more than the task metrics for this particular app
- Any bug or dead-end hit by accident (e.g. a screen that doesn't render
  because of the four-edit-screen gotcha in `CLAUDE.md` — treat these as bugs
  to fix, not as usability findings about the user)

## Synthesis and what happens next

After all sessions: affinity-map the friction points and quotes, don't
average the 1–5 ratings into a headline number — n=6–8 isn't large enough for
that to mean anything, and `docs/research.md`'s rule about honest framing
applies here too. Fix anything that:
- blocks a task outright (real bug)
- causes more than one tester to describe discovery as popularity-ranked
  (positioning failure — likely a copy or visual-weight fix, not a feature)
- causes more than one tester to describe a paid tier as buying reach
  (same — fix the copy in `docs/subscription-model.md` and wherever it's
  reflected in-app)

Only once those fixes land does the prototype go into the A/B test in
`docs/ab-test-plan.md`. Running the A/B test on top of an unfixed comprehension
problem would just measure the same confusion twice, under two different
screens.

## Ethics and consent

- Tell each tester upfront: student prototype, no real audio, no real
  accounts or payments, session is recorded for research notes only.
- Get explicit recording consent before starting (verbal, logged, or a short
  consent form — whichever the course's ethics process requires; check with
  the supervisor whether this needs formal Kingston ethics sign-off before
  recruiting, since it's human-subjects data collection even at this scale).
- Store recordings/notes with testers identified only by a session number;
  quotes used in the write-up stay anonymous.
- Reddit/Discord usernames are personal data — don't carry them into the
  write-up or any shared doc beyond the recruiting/scheduling step.
