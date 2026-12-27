---
name: how-we-work
description: Workflow for any non-trivial change - facts, plan, worker, fresh check. Read before planning or splitting work across agents, in every project.
---
The project's own CLAUDE.md wins over this file.

## Steps
1. **Facts.** Reproduce the problem and go to the source: file and line, command and output, the page's own words. A claim in a prompt, a note or memory is a hint until checked. Done when every fact the plan needs has its source, or is written as "not checked".
2. **Plan.** Files, behaviour, the test that fails today, how it is verified. Show it and wait for the user's OK; the OK covers the steps it lists. A change that one command proves needs no plan.
3. **Change.** Failing test first, then the fix, in separate commits. One topic, few files.
4. **Fresh check** by somebody who did not write it: run the tests again, then read every changed line. After a fix, check only the changed part again.
5. **Report.** What changed, the evidence, what was not checked. Say "done" only for what was tested where it can fail.

## Who does what
You are the lead: you decide with the user, and you alone push, send, publish, merge or spend money, each after an OK. Agents see only their task text.

| Step | Agent | How many |
|---|---|---|
| Read code, logs, docs, the web | `facts` | 2-4 at once, one question each |
| Change code with its tests | `worker` | one per change |
| Run the tests again | `verifier` | once |
| Read the final diff, a plan or a text | `skeptic` | once |

Do it yourself when one command answers it or when the steps need each other. At most 4 agents at once, and one that runs heavy tests, so the computer does not run out of memory. Check an agent's key facts yourself before you pass them on.

**Task text:** the goal in one sentence; what is known, with paths and when it was read; done when (a command and its result); what is off limits; where to write and what to return.

## Skills by step
| When | Skill |
|---|---|
| The cause of a failure is not proven | `diagnosing-bugs` |
| Two fixes failed on the same gate | `principle-attack-the-premise` |
| Writing tests | `tdd` |
| The same mistake a second time | `correct` |
| Writing a skill, an agent or a CLAUDE.md | `writing-for-agents` |

For "how is it going" or "what's next": `ketchup`.

## Changing the workflow
Everything lives in the repository that these files are linked from; its README says where a new skill or agent goes. Show the change before you make it.
