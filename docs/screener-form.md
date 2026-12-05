# Screener form

Pre-booking screener for `docs/usability-test-plan.md`. Built as a Google
Form (the same tool the n=37 survey in `docs/research.md` used), with only
the form link posted to Reddit/Discord — never a booking link directly, and
never a link to a recorded session.

Why a form instead of a live Artifact: screening and booking needs to work for
anonymous strangers clicking a link from Reddit, who have no claude.ai account
and no write access to an app's data store. A plain form has no such sign-in
requirement, so it's the only reliable option for this audience.

The form is set to **collect email addresses** (for scheduling), with "Limit
to 1 response" turned off so someone can re-submit after a mistake. No
question here is made publicly visible as a results summary — responses stay
private to the researcher.

## Intro text (top of form)

> **Rad Rabbit Records — 15 min to help test a prototype**
>
> We're testing a discovery app for independent/emerging artists as a student
> project at Kingston School of Art. No real audio, no real accounts, nothing
> you do here affects a real artist or real money.
>
> This form is just to see if you're a good fit for a ~30-minute video call
> where you try the app and talk us through it. Not everyone who fills this in
> will be contacted — we're looking for a small, specific group.
>
> Your answers are used for scheduling and research only, never shared
> publicly, and any quotes used in the write-up will be anonymous.

## Questions

1. **Email or Discord handle** (short answer, required)
   For scheduling only.

2. **Where did you see this?** (dropdown, required)
   Options: Reddit — r/indieheads · Reddit — r/UKmusic · Reddit — r/emergingmusicians · Reddit — other subreddit · Discord/forum · Kingston society/campus · Other
   (This tracks which channel actually produces testers, the same spirit as
   the `?src=` tagging in `docs/ab-test-plan.md`, done manually here since
   this is pre-screening, not in-app analytics.)

3. **Do you listen to music most days?** (yes/no, required)

4. **In the past year, have you actively followed, saved, or gone to see a
   live show by an artist with roughly under 50,000 monthly listeners?**
   (yes/no, required)
   This is the core fit question — see `docs/usability-test-plan.md`'s
   screener criteria. "Yes" is the answer being looked for.

5. **Which best describes you?** (multiple choice, required)
   - I mainly listen
   - I post/release music myself
   - Both
   Selecting "post/release music myself" or "Both" reveals question 6
   (Google Forms: set as a section-branching question).

6. *(conditional — shown only if Q5 ≠ "I mainly listen")*
   **Roughly how many monthly listeners does your music get?**
   (multiple choice: Under 1,000 · 1,000–10,000 · 10,000–50,000 · Over 50,000)
   One artist-role tester under ~10,000 is the target; this routes them
   correctly.

7. **Do you design, build, or research digital products as part of your job
   or degree?** (yes/no, required)
   "Yes" doesn't disqualify automatically, but "no" answers get priority —
   see the expert-bias note in `docs/usability-test-plan.md`.

8. **Could you do a ~30-minute video or voice call, with your screen shared?**
   (yes/no, required)

9. **What device would you use for the call?** (multiple choice, required)
   - Phone
   - Laptop/desktop
   - Either works

10. **Time zone** (short answer, required)
    Free text is fine (e.g. "GMT", "EST") — this is a small sample, not worth
    a dropdown.

11. **Rough availability over the next two weeks** (paragraph, optional)
    Free text — days/times that work, or "flexible."

12. **One line: name an independent or unsigned artist you've found recently.**
    (short answer, optional)
    Not a disqualifier either way — just a cheap authenticity signal, and a
    nice way to open the actual interview later ("tell me about finding
    [artist]").

13. **Consent** (checkbox, required)
    "I understand this session will be recorded (audio and screen) for
    research purposes only, that my data will be anonymized in any write-up,
    and that I can stop at any time."

## Selection logic (manual, not built into the form)

Responses get priority when they're:
- Q4 = yes, Q3 = yes, Q8 = yes
- Q7 = no (non-expert slots filled first; a "yes" here still works as a
  backup if slots are hard to fill)
- At least one Q5 = "post/release music myself" or "Both," with Q6 under
  10,000, reserved for the artist-role slot in `docs/usability-test-plan.md`

No rejection message goes out to anyone — only the n=6–8 selected get
contacted, and the rest go unanswered. This is a small student study, not a
service with an SLA, and a "sorry, not selected" message to a stranger on
Reddit buys nothing.

## After building the form

Only the form link (not the Google Form's results view) gets posted to the
channels listed in `docs/usability-test-plan.md` → Recruiting channels, with
each community's self-promotion/research rules respected.
