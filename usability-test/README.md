# Rad Rabbit — usability test build

Same prototype as the published link, with the usability test built in.
The difference: hosted here, the page can talk to Google, so a finished
session **posts itself to the form**. The participant taps nothing and never
sees a result code.

## 1. The form

A Google Form with **one** question, type **Paragraph (long answer)**,
titled `Result code`. Nothing else.

In the form: **Responses → the green Sheets icon** creates the sheet the
answers land in.

## 2. The pre-filled link

Form editor → **⋮ → Get pre-filled link** → `TEST` typed into the box →
**Get link** → copied.

It looks like:
`https://docs.google.com/forms/d/e/1FAIpQL.../viewform?usp=pp_url&entry.123456789=TEST`

## 3. Already wired

`index.html` already carries the form link in `var FORM_PREFILL=...`, so
automatic sending is on. Swapping the form means replacing that one string.

## 4. Deploy

From the project root:

```
npx vercel --prod
```

Or this folder dragged onto vercel.com/new. The result is a URL like
`rad-rabbit-test.vercel.app` — that's the link that goes on Reddit.

## What happens then

A finished participant has the result posted to the form in the background,
and the row appears in the sheet. No login, no code, no copying.

If sending ever fails (offline, form deleted), the page falls back on its
own: it shows one **Send result** button that opens the form with the answer
already filled in, and the code only if the participant asks for it.

## Getting the results out

Two ways, both fine:

- **From the sheet** — File → Download → Microsoft Excel. Raw rows, one JSON
  per response.
- **From the app** — **View collected results**, the sheet's response column
  pasted into the paste box, then **Download Excel** for the parsed
  three-sheet workbook (Steps / Tasks / Sessions). On this hosted build, the
  sheet's link can also be pasted into *Remote participants*, which reads the
  sheet itself, as long as the sheet is published to the web
  (File → Share → Publish to web → CSV).

## Getting to the results screen

Participants never see it. Two ways in, for the researcher:

- **Five quick taps** on the small "Rad Rabbit Records" label above the
  "Usability test" heading (works everywhere, including the published artifact).
- On this self-hosted copy, **`?results`** added to the address.
