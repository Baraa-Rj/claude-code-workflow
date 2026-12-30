---
name: send-when-checked
description: Take a message, comment or review reply from draft to sent, with a fresh check in between. Use before drafting a text for somebody else, and on "send it" or "post it when the skeptic is ready".
---
1. **Draft.** Check each claim at its source yourself.
2. **Check.** Run the `skeptic` agent on the draft, with the message being answered and the evidence as files. A text with no claim in it, such as a thank-you, needs no skeptic.
3. **Show** the corrected draft, then one line: `Checked: <each claim and its source>, thread read at <time>. Skeptic: <what it changed, "nothing" or "not run">. Not checked: <what, or "nothing">.`
4. **Send** after the user's yes. Read the thread again first; if something new changes the answer, show the new draft.

"Send it when the skeptic is ready" is the yes, given early, and so is "yes, if you double checked". It covers only the text that the user saw. If the text changed after it, also by one word, show the new version and wait. If only the thread changed, check the text against it again. Send only when the text is still right and unchanged.
