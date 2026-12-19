# Report on my own MCP server

## Was the agent able to use the tools of my server correctly?

Mostly. The Edmonton and Flyers answers were right, but for "NYR players with 10–19 goals" it listed Berard, Jones and Brodzinski with their points instead of goals. The tools return each player as one string like "12 + 7 = 19", and the agent read the wrong number. For the Flyers it also called team_players and filtered the list itself instead of using query_players.

## How did the docstrings affect the agent's behaviour?

Because the docstring says teams are three-letter codes, it turned "Flyers" into PHI and "Edmonton" into EDM. query_players has no "fewer than" option, so the agent had to filter the NYR players itself, and that's where it went wrong.

## What risks would there be in a server that could change data or fetch data from untrusted sources?

If the agent misreads a request like it did here, a server that changes data would change the wrong data. Untrusted data can contain prompt injection, for example text that tells the agent to call other tools, so such a server shouldn't be combined with tools that can do damage.
