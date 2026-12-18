---
name: ui-testaus
description: 'Tests the web user interface of the application with a browser. Use when the user interface has been changed or when asked to test the user interface.'
---
Test the rock paper scissors web UI by actually using it in a browser. Don't change any code, just test and report.

## 1. Start the app

1. In the project root run `uv run python src/app.py` in a background terminal.
2. The app runs at http://localhost:5001. Wait until it answers before testing.
3. If the port is already in use the app is probably already running, so just use it.
4. Stop the app when you are done, but only if you started it yourself.

## 2. Use the browser

Do all testing with the browser tools of the Playwright MCP server (navigate, click, snapshot etc). Don't run the Robot Framework tests or curl instead, the point is to use the UI like a user would.

Take a snapshot after each step and check the page text, don't guess what happened.

Good to know:
- Starting a game from the menu always starts a fresh game.
- The simple AI ("Player vs AI") always plays Paper, Scissors, Rock, Paper, ... in that order. So the winning moves are Scissors, Rock, Paper, Scissors, ... and the losing moves Rock, Paper, Scissors, ...
- The game ends when someone has at least 3 wins AND a lead of 2 wins. Draws don't count.

## 3. What to test

Menu
- The menu shows all three modes: Player vs Player, Player vs AI, Player vs Smart AI
- Clicking the logo goes back to the menu

Player vs AI
- Win, loss and draw rounds show the right result text and both moves
- Score and the x/3 progress labels update
- Recent rounds shows max 5 rounds, newest first

Player vs Smart AI
- The game starts and rounds work (the smart AI opens with Rock)

Player vs Player
- After player 1 picks, the move is hidden and it says it's player 2's turn
- After player 2 picks, the result is shown and the turn goes back to player 1

Game ending (use Player vs AI)
- 3-0 ends the game and shows the Game over screen with the winner
- 3-2 does NOT end the game, one more win to 4-2 ends it
- 3-3 continues, 5-3 ends it
- Draws don't count, e.g. 3 draws and then 3 wins ends at 3-0
- After the game is over there are no move buttons, and reloading the page still shows Game over
- "End game" ends a game early and "Play again" goes back to the menu

Invalid input
- Send an invalid move (e.g. `x`) to `/siirto` with a form POST from the browser (e.g. with a JavaScript fetch in the page). The score must not change.
- POST to `/uusi/z` (unknown mode). It should just go back to the menu.
- Go to http://localhost:5001/peli with no game running. It should redirect to the menu.

## 4. Report

At the end give:

1. A table with each tested situation, what was expected, what happened and PASS or FAIL
2. A list of bugs or weird stuff you saw (wrong texts, layout problems, errors), with the page and how to reproduce it
3. Anything you couldn't test and why

Keep it short, don't list passing steps in detail.
