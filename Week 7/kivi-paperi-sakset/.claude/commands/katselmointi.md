---
description: review the code and tell what's wrong
---
Review the code of this project (the stuff in src/ and the tests) and tell me what you find. dont change any code, just report.

Check these:

1. design principles
   - repetition / copy paste, is the same logic written in many places (DRY)
   - unnecessary dependencies, do classes depend on concrete stuff they dont need to, could it use dependency injection
   - also if you see other stuff like a class doing too many things (single responsibility), bad names, magic numbers, code smells etc mention it

2. tests
   - how much of the code is actually tested, what parts have no tests at all
   - are the tests any good, do they test real behaviour or just something trivial
   - are there tests that could break for dumb reasons

3. security
   - is the app started with debug=True
   - are there hard coded secrets (secret keys, passwords, tokens etc)
   - is user input validated, what happens if someone sends weird stuff to the routes

4. scope
   - the review covers the whole project and must not be limited to git diff, i.e. the latest changes
   - the agent first makes a list of all source code and test files of the project and goes through each one
   - the agent does the review itself and does not delegate it to a subagent
   - the agent does not change files during the review
   - each aspect is handled in its own section, and if nothing worth remarking is found for some aspect, this is stated with a justification
   - for each finding, the file and lines and a suggested fix are given
   - at the end of the report, all files that were gone through are listed

For each thing say the file and line, how bad it is (big / small) and a short idea how to fix it. if something is fine just say its fine, dont make up problems.
