*** Comments ***
The game ends as soon as either side reaches five wins; draws do not count.
The simple AI plays Paper, Scissors, Rock, Paper, ... so these moves win every round:
Scissors, Rock, Paper, Scissors, Rock, ...  and these lose: Rock, Paper, Scissors, ...

*** Settings ***
Resource  resource.robot
Suite Setup     Open And Configure Browser
Suite Teardown  Close Browser
Test Setup      Start Game  Player vs AI

*** Test Cases ***
Win Limit Is Shown During The Game
    Get Text  body  *=  first to 5 wins

Progress Toward Five Wins Is Shown For Both Sides
    Get Text  id=edistys-1  ==  0/5
    Get Text  id=edistys-2  ==  0/5
    Play Moves  Scissors  Rock  Scissors
    Get Text  id=edistys-1  ==  2/5
    Get Text  id=edistys-2  ==  1/5

Game Continues After Four Wins
    Play Moves  Scissors  Rock  Paper  Scissors
    Score Should Be  4  0  0
    Game Should Still Be Running

Player Wins The Game With Five Wins
    Play Moves  Scissors  Rock  Paper  Scissors  Rock
    Game Should Be Over
    Score Should Be  5  0  0
    Turn Text Should Contain  You won!
    Result Should Be  ✊ vs ✌️

Computer Wins The Game With Five Wins
    Play Moves  Rock  Paper  Scissors  Rock  Paper
    Game Should Be Over
    Score Should Be  0  0  5
    Turn Text Should Contain  Computer won!

Draws Do Not Count Toward Five Wins
    Play Moves  Paper  Scissors  Rock  Scissors  Rock  Paper  Scissors
    Score Should Be  4  3  0
    Game Should Still Be Running
    Play Move  Rock
    Game Should Be Over
    Score Should Be  5  3  0

Finished Game Stays Over After Reload
    Play Moves  Scissors  Rock  Paper  Scissors  Rock
    Go To  ${GAME_URL}
    Game Should Be Over
    Score Should Be  5  0  0

Player 2 Wins A Two Player Game With Five Wins
    Start Game  Player vs Player
    Play Moves  Rock  Paper  Rock  Paper  Rock  Paper  Rock  Paper
    Game Should Still Be Running
    Play Moves  Rock  Paper
    Game Should Be Over
    Score Should Be  0  0  5
    Turn Text Should Contain  Player 2 won!

*** Keywords ***
Game Should Be Over
    Get Text  body  *=  Game over
    Get Element Count  button[name="siirto"]  ==  0

Game Should Still Be Running
    Get Element Count  button[name="siirto"]  ==  3
