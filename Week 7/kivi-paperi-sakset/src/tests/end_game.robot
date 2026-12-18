*** Comments ***
These tests play against the simple AI, whose moves are Paper, Scissors, Rock, ...

*** Settings ***
Resource  resource.robot
Suite Setup     Open And Configure Browser
Suite Teardown  Close Browser
Test Setup      Start Game  Player vs AI

*** Test Cases ***
Ending Game Shows Final Score And Winner
    Play Moves  Scissors  Paper
    End Game
    Get Text  body  *=  Game over
    Get Text  body  *=  2 rounds
    Score Should Be  1  0  1
    Turn Text Should Contain  It's a tie.

Player Wins The Game
    Play Move  Scissors
    End Game
    Get Text  body  *=  1 round
    Turn Text Should Contain  You won!

Computer Wins The Game
    Play Move  Rock
    End Game
    Turn Text Should Contain  Computer won!

Play Again Returns To Main Page
    End Game
    Click  text=Play again
    Main Page Should Be Open

Ended Game Can Not Be Continued
    End Game
    Go To  ${GAME_URL}
    Main Page Should Be Open
