*** Comments ***
The smart AI (TekoalyParannettu) plays Rock for its first two moves and then
predicts the player's next move from the moves it remembers.

*** Settings ***
Resource  resource.robot
Suite Setup     Open And Configure Browser
Suite Teardown  Close Browser
Test Setup      Start Game  Player vs Smart AI

*** Test Cases ***
Smart AI Opens With Rock
    Play Move  Paper
    Result Should Be  ✋ vs ✊
    Result Should Be  You win!

Smart AI Counters A Repeated Move
    Play Moves  Paper  Paper  Paper
    Result Should Be  ✋ vs ✌️
    Result Should Be  Computer wins!
    Score Should Be  2  0  1
