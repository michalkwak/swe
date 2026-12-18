*** Comments ***
The simple AI (Tekoaly) always plays Paper, Scissors, Rock, Paper, ... in that order,
so every round in these tests has a known outcome.

*** Settings ***
Resource  resource.robot
Suite Setup     Open And Configure Browser
Suite Teardown  Close Browser
Test Setup      Start Game  Player vs AI

*** Test Cases ***
Player Wins A Round
    Play Move  Scissors
    Result Should Be  You win!
    Result Should Be  ✌️ vs ✋
    Score Should Be  1  0  0

Computer Wins A Round
    Play Move  Rock
    Result Should Be  Computer wins!
    Score Should Be  0  0  1

Round Ends In A Draw
    Play Move  Paper
    Result Should Be  Draw
    Score Should Be  0  1  0

Score Accumulates Over Rounds
    Play Moves  Scissors  Paper  Rock
    Score Should Be  1  1  1

Played Rounds Are Listed In History
    Play Moves  Scissors  Paper  Rock
    History Should Have Rounds  3
    Get Text  .historia li >> nth=0  *=  Draw

History Shows Only The Five Latest Rounds
    Play Moves  Rock  Rock  Rock  Rock  Rock  Rock  Rock
    History Should Have Rounds  5
    Score Should Be  2  2  3
