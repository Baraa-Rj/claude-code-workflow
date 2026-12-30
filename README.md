# Claude Code workflow

Skills and agents for [Claude Code](https://claude.com/claude-code) that split a change into four jobs: find the facts, make the change, run the tests again, and read the result with fresh eyes.

The workflow itself is [`skills/how-we-work/SKILL.md`](skills/how-we-work/SKILL.md).

## Agents
| Agent | Job |
|---|---|
| `facts` | Answers one question by reading, with its evidence |
| `worker` | Makes one change, with a failing test first |
| `verifier` | Runs the tests again and proves they fail without the fix |
| `skeptic` | Checks a finished diff, plan or text against its sources |

The chat you talk to is the lead. It plans with you, and it alone pushes, publishes or merges, after your OK.

## Skills
| Skill | For | Source |
|---|---|---|
| `how-we-work` | The workflow, step by step | own |
| `ketchup` | Where everything stands and what waits for you | rewritten from pstack |
| `send-when-checked` | A message or comment from draft to sent, with a fresh check in between | own |
| `long-run` | A long job that goes on when the chat or the editor closes (Linux with systemd) | own |
| `next-chat` | Closing a chat so that the next one can go on without it | own |
| `correct` | Making a repeated mistake impossible | pstack |
| `principle-attack-the-premise` | Two fixes failed on the same gate | pstack |
| `diagnosing-bugs` | A failure whose cause is not proven | mattpocock/skills |
| `tdd` | Tests worth keeping | mattpocock/skills |
| `writing-for-agents` | Writing skills, agents and CLAUDE.md files | mattpocock/skills |

## Install
```bash
git clone https://github.com/Baraa-Rj/claude-code-workflow.git
cd claude-code-workflow
./link.sh
```
`link.sh` links each skill and agent into `~/.claude`. It never replaces a file of yours, and running it again is safe. Start a new chat to see them. To remove one, delete it here and run `./link.sh` again.

## Credits
- [mattpocock/skills](https://github.com/mattpocock/skills), MIT, by Matt Pocock. The two-part diff report of the `skeptic` also follows its code review skill.
- pstack in [cursor/plugins](https://github.com/cursor/plugins), MIT, by Lauren Tan.

Some of these skills were changed. Each one keeps its original license in its folder.
