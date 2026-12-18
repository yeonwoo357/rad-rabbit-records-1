# Usability test build

A separate deployment of the same prototype with the test instrumentation
built in, used for the Reddit-recruited round summarised in the main
[`README.md`](../README.md).

A finished session encodes its own results — steps reached, time, taps, the
final rating and comments — and posts them in the background to a Google
Form, so the participant never sees or copies a code. If sending fails
(offline, form deleted), the page falls back to one **Send result** button
that opens the form with the answer already filled in.

The form collects one long-answer field per response; the raw rows land in a
connected Sheet. The app has its own decoder for them — a **View collected
results** screen that parses the sheet's response column back into the
three tables in [`analysis/`](../analysis/) (Sessions, Tasks, Steps), so the
results don't have to be read by hand out of encoded text.

The results screen is hidden from participants and reachable only by the
researcher, through a non-obvious interaction, to keep it out of the tested
flow.
