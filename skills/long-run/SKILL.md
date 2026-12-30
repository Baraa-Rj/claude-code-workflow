---
name: long-run
description: Run a long job (a full test suite, a build, a local CI run) so that it goes on when the chat, the terminal or the editor closes. Use before starting a command that takes more than about ten minutes and is expensive to lose. Linux with systemd only.
---
A background task of the chat ends with the chat. `scripts/long-run.sh` next to this file starts the job in its own systemd scope instead.

1. **Start:** `long-run.sh start <name> <new log file> <command> [argument ...]`. It fails when the name is in use, the log is not empty, or the job did not start. Write the name and the log path into the notes of the task.
2. **Wait** in a background task: `long-run.sh wait <name> <log file>`. After a restart of the chat, start only this wait again.
3. **Read the result.** Exit 0 is success, 1 a failed job, 3 a job that was killed or never started. The last line of the log is `job-exit=<n>`; without it the job did not finish, whatever the lines above say.

Stop a job with `long-run.sh stop <name>`.

- A step that pushes, publishes or spends money stays in the chat, so that stopping the chat stops it.
- The scope keeps one crash from ending the other programs. It does not give the job more memory: when the memory is full, Linux can still kill the job.
- A reboot stops the job, and so does a logout, unless lingering is on. Turning it on (`loginctl enable-linger`) is the user's decision.
