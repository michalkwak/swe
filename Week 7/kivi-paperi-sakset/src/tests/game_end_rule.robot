*** Comments ***
The game ends when a player has at least three wins and a lead of at least two wins.
Draws do not count.

The simple AI plays Paper, Scissors, Rock, Paper, ... so in round n:
    winning move:  Scissors, Rock, Paper, Scissors, Rock, Paper, ...
    losing move:   Rock, Paper, Scissors, Rock, Paper, Scissors, ...
    drawing move:  Paper, Scissors, Rock, Paper, Scissors, Rock, ...

*** Settings ***
Resource  resource.robot
Suite Setup     Open And Configure Browser
Suite Teardown  Close Browser
Test Setup      Start Game  Player vs AI

*** Test Cases ***
Progress Toward Three Wins Is Shown For Both Sides
    Get Text  id=edistys-1  ==  0/3
    Get Text  id=edistys-2  ==  0/3
    Play Moves  Scissors  Rock  Scissors
    Get Text  id=edistys-1  ==  2/3
    Get Text  id=edistys-2  ==  1/3

Game Continues With Two Wins
    Play Moves  Scissors  Rock
    Score Should Be  2  0  0
    Game Should Still Be Running

Player Wins The Game Three To Zero
    Play Moves  Scissors  Rock  Paper
    Game Should Be Over
    Score Should Be  3  0  0
    Turn Text Should Contain  You won!
    Result Should Be  ✋ vs ✊

Computer Wins The Game Three To Zero
    Play Moves  Rock  Paper  Scissors
    Game Should Be Over
    Score Should Be  0  0  3
    Turn Text Should Contain  Computer won!

Game Ends Three To One
    Play Moves  Scissors  Paper  Paper  Scissors
    Game Should Be Over
    Score Should Be  3  0  1
    Turn Text Should Contain  You won!

Three Wins With A One Win Lead Does Not End The Game
    Play Moves  Scissors  Rock  Scissors  Rock  Rock
    Score Should Be  3  0  2
    Game Should Still Be Running
    Play Move  Paper
    Game Should Be Over
    Score Should Be  4  0  2

Tied Game Continues Until Someone Leads By Two
    Play Moves  Scissors  Paper  Paper  Rock  Rock  Scissors
    Score Should Be  3  0  3
    Game Should Still Be Running
    Play Move  Scissors
    Score Should Be  4  0  3
    Game Should Still Be Running
    Play Move  Rock
    Game Should Be Over
    Score Should Be  5  0  3
    Turn Text Should Contain  You won!

Two Win Lead Without Three Wins Does Not End The Game
    Play Moves  Rock  Paper
    Score Should Be  0  0  2
    Game Should Still Be Running

Player Comes Back From Two Losses
    Play Moves  Rock  Paper  Paper  Scissors  Rock
    Score Should Be  3  0  2
    Game Should Still Be Running
    Play Move  Paper
    Game Should Be Over
    Score Should Be  4  0  2
    Turn Text Should Contain  You won!

Draws Do Not Count Toward The Wins
    Play Moves  Paper  Scissors  Rock
    Score Should Be  0  3  0
    Game Should Still Be Running
    Play Moves  Scissors  Rock  Paper
    Game Should Be Over
    Score Should Be  3  3  0

Finished Game Stays Over After Reload
    Play Moves  Scissors  Rock  Paper
    Go To  ${GAME_URL}
    Game Should Be Over
    Score Should Be  3  0  0

Player 2 Wins A Two Player Game Three To One
    Start Game  Player vs Player
    Play Moves  Rock  Paper  Rock  Scissors  Rock  Paper
    Score Should Be  1  0  2
    Game Should Still Be Running
    Play Moves  Rock  Paper
    Game Should Be Over
    Score Should Be  1  0  3
    Turn Text Should Contain  Player 2 won!

*** Keywords ***
Game Should Be Over
    Get Text  body  *=  Game over
    Get Element Count  button[name="siirto"]  ==  0

Game Should Still Be Running
    Get Element Count  button[name="siirto"]  ==  3
