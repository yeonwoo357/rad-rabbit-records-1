# Rad Rabbit — usability test build

Same prototype as the published link, with the usability test built in.
The difference: hosted here, the page is allowed to talk to Google, so a
finished session is **posted to the form by itself**. The participant taps
nothing and never sees a result code.

## 1. Make the form

A Google Form with **one** question, type **Paragraph (long answer)**,
titled `Result code`. Nothing else.

In the form: **Responses → the green Sheets icon** — that creates the sheet
your answers land in.

## 2. Get the pre-filled link

Form editor → **⋮ → Get pre-filled link** → type `TEST` in the box →
**Get link** → copy.

It looks like:
`https://docs.google.com/forms/d/e/1FAIpQL.../viewform?usp=pp_url&entry.123456789=TEST`

## 3. Already wired

`index.html` already carries the form link in `var FORM_PREFILL=...`, so
automatic sending is on. Replace that one string if you ever swap the form.

## 4. Deploy

From the project root:

```
npx vercel --prod
```

Or drag this folder onto vercel.com/new. You get a URL like
`rad-rabbit-test.vercel.app` — that is the link to put on Reddit.

## What happens then

Participant finishes → the page posts the result to your form in the
background → the row appears in your sheet. No login, no code, no copying.

If sending ever fails (offline, form deleted), the page falls back on its own:
it shows one **Send result** button that opens the form with the answer already
filled in, and the code only if the participant asks for it.

## Getting the results out

Two ways, both fine:

- **From the sheet** — File → Download → Microsoft Excel. Raw rows, one JSON
  per response.
- **From the app** — open **View collected results**, paste the sheet's
  response column into the paste box, then **Download Excel** for the parsed
  three-sheet workbook (Steps / Tasks / Sessions). On this hosted build you can
  also paste the sheet's link into *Remote participants* and it will read the
  sheet itself, as long as the sheet is published to the web
  (File → Share → Publish to web → CSV).

## Getting to the results screen

Participants never see it. Two ways in for you:

- **Five quick taps** on the small "Rad Rabbit Records" label above the
  "Usability test" heading (works everywhere, including the published artifact).
- On this self-hosted copy, add **`?results`** to the address.
