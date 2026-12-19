# Reflection on using AI in software development

## How did my use of AI change during the course?

I had used Claude Code for a while before the course, but it was mostly vibe coding. I already knew about CLAUDE.md and skills and used them quite often, but I didn't really check what the agent did as long as the result seemed to work. During the course I learned more about proper testing, CI/CD and code review. Now I give the agent clear limits, run the tests after every change and read the diff before accepting anything. This made using agents more secure and also more fun, because I can trust the result more.

## Where did AI help the most, and where was it a hindrance?

AI helped the most with understanding code, writing tests and code review. It explained unfamiliar code and topics quickly, and it wrote tests much faster than I would have. The code review prompt found real problems like a hard coded debug=True and an outdated rule text.

The biggest hindrance was that the agent went beyond the scope. It deleted a committed test file without checking first, and I had to tell it to only make the change I asked for and not to commit. Its tests also needed checking, since it got two test expectations wrong and the Playwright MCP run skipped some games where the real bugs would be. So the agent does what it thinks is useful, not always what I asked.

## Which software engineering practices are the most important when using agents?

Automated tests and CI are the most important. An agent can change a lot of code in seconds, and tests are the fastest way to see if it broke something. Small changes and git come next. When every change is small and I check git status and the diff, it's easy to see what the agent did and undo it. Code review is the third. AI code can look fine but still have hidden bugs, so someone has to read it, and an AI reviewer can help with that too. Like the course material says, AI amplifies the team so these practices matter even more than without it.

## What ground rules would I agree on with my team or at a workplace?

- Everyone understands the code they commit, even if an AI wrote it.
- A human reviews all AI generated code before it's merged.
- Tests must pass before a change is merged.
- The repository has a shared instructions file (CLAUDE.md or AGENTS.md) with the project's rules, like reuse existing code and how to run the tests, so everyone's agent works the same way.

## How did AI affect how much we discussed the code with the team?

We discussed more. AI helped us understand code and topics we were unfamiliar with and sped up writing tests and reviewing each other's code. Because of that we had more time to talk about the solutions themselves. We still discussed our solutions with each other outside of AI, and the AI was more of a starting point for the discussion than a replacement for it.
