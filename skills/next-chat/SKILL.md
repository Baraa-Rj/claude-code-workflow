---
name: next-chat
description: Close this chat so that the next one can go on without it. Use when the user wants a new chat, says this one is too long, or is about to switch the Claude account, and when the chat's task is done.
---
The state goes into the project's own handoff file. If there is none, use `HANDOFF.md` in the project folder and leave it uncommitted.

1. **Save first.** Write what you know now into the handoff, before any check: a usage limit can end the chat at any moment.
2. **Running jobs.** For each: what it proves, its name and log path, and the next step when it ends. Name every job that would stop with this chat (the skill `long-run` avoids that). Stop this chat's own watches, so that two chats don't react to one change.
3. **Check.** Compare the notes with git and with the services they name. List uncommitted changes, and commits that exist only on this computer.
4. **Handoff.** Rewrite it as ONE current state: the goal, what is done and its evidence, the next step, what is not checked. List each approval that is still unused, with its exact scope, and remove the used ones.
5. **Lessons, only when the user asks for them.** At most three mistakes that cost time in this chat, each with its evidence and the one script, test or rule that would have stopped it. Show them and change nothing before the user's OK.
6. **Reply.** Can this chat be closed now, or after which job? Then the lines to paste into the next chat, its first step, and the open approvals.

**Account switch:** after it this chat can answer "this session can't continue on your current sign-in". Go on in a new chat, or in a copy with `/fork`. Connectors belong to the claude.ai account, so the next chat first checks that they answer.
