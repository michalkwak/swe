*** Settings ***
Resource  resource.robot
Suite Setup     Open And Configure Browser
Suite Teardown  Close Browser
Test Setup      Start Game  Player vs Player

*** Test Cases ***
Player 1 Moves First
    Turn Text Should Contain  Player 1, your move

Player 1 Move Is Hidden From Player 2
    Play Move  Rock
    Turn Text Should Contain  Player 1 has chosen
    Turn Text Should Contain  Player 2, your move
    No Result Should Be Shown
    Score Should Be  0  0  0

Player 1 Wins A Round
    Play Moves  Rock  Scissors
    Result Should Be  ✊ vs ✌️
    Result Should Be  Player 1 wins!
    Score Should Be  1  0  0

Player 2 Wins A Round
    Play Moves  Rock  Paper
    Result Should Be  Player 2 wins!
    Score Should Be  0  0  1

Round Ends In A Draw
    Play Moves  Scissors  Scissors
    Result Should Be  Draw
    Score Should Be  0  1  0

Turn Returns To Player 1 After A Round
    Play Moves  Rock  Paper
    Turn Text Should Contain  Player 1, your move
    History Should Have Rounds  1
