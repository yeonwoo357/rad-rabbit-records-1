# Screener form

Pre-booking screener for `docs/usability-test-plan.md`. Build this as a Google
Form (same tool the n=37 survey in `docs/research.md` used) and post only the
form link to Reddit/Discord — never a booking link directly, and never a link
to a recorded session.

Why a form instead of a live Artifact: screening and booking needs to work for
anonymous strangers clicking a link from Reddit, who have no claude.ai account
and no write access to an app's data store. A plain form has no such sign-in
requirement, so it's the only reliable option for this audience.

Set the form to **collect email addresses** (for scheduling) but turn off
"Limit to 1 response" if you want to let someone re-submit after a mistake.
Don't make any question here publicly visible as a results summary — keep
responses private to the researcher.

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
   (Lets you track which channel actually produces testers, same spirit as the
   `?src=` tagging in `docs/ab-test-plan.md`, done manually here since this is
   pre-screening, not in-app analytics.)

3. **Do you listen to music most days?** (yes/no, required)

4. **In the past year, have you actively followed, saved, or gone to see a
   live show by an artist with roughly under 50,000 monthly listeners?**
   (yes/no, required)
   This is the core fit question — see `docs/usability-test-plan.md`'s
   screener criteria. "Yes" is what we're looking for.

5. **Which best describes you?** (multiple choice, required)
   - I mainly listen
   - I post/release music myself
   - Both
   If "post/release music myself" or "Both" is selected, show question 6
   (Google Forms: set this as a section-branching question).

6. *(conditional — shown only if Q5 ≠ "I mainly listen")*
   **Roughly how many monthly listeners does your music get?**
   (multiple choice: Under 1,000 · 1,000–10,000 · 10,000–50,000 · Over 50,000)
   We want one artist-role tester under ~10,000; this routes them correctly.

7. **Do you design, build, or research digital products as part of your job
   or degree?** (yes/no, required)
   "Yes" doesn't disqualify automatically, but we'll prioritize "no" answers —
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

## Selection logic (do this manually, not in the form)

Prioritize responses that are:
- Q4 = yes, Q3 = yes, Q8 = yes
- Q7 = no (fill non-expert slots first; a "yes" here is fine as a backup if
  slots are hard to fill)
- At least one Q5 = "post/release music myself" or "Both," with Q6 under
  10,000, reserved for the artist-role slot in `docs/usability-test-plan.md`

Don't message anyone a rejection. Just contact the n=6–8 selected and let the
rest go unanswered — this is a small student study, not a service with an SLA,
and a "sorry, not selected" message to a stranger on Reddit buys nothing.

## After building the form

Post only the form link (not the Google Form's results view) to the channels
listed in `docs/usability-test-plan.md` → Recruiting channels, respecting each
community's self-promotion/research rules.
