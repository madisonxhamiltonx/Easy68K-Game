*-----------------------------------------------------------
* Title      : Check Win Condition
* Written by : Madison Hamilton
* Date       : 02/19/25
* Description: This file checks if any tile has reached 2048.
*-----------------------------------------------------------
CheckWin:
    lea     GameGrid,a0        ; Load game grid base address
    moveq   #15,d7             ; Loop through all 16 tiles (4x4 grid)

CheckTiles:
    move.w  (a0),d0            ; Load tile value
    cmp.w   #512,d0           ; Compare with 2048
    beq     WinGame            ; If 2048 found, jump to win screen

    addq.l  #2,a0              ; Move to next tile
    dbra    d7,CheckTiles      ; Loop through all tiles

    move.w  #0,d0
    rts
WinGame:
    move.w  #1,d0
    rts














*~Font name~Courier New~
*~Font size~13~
*~Tab type~1~
*~Tab size~4~
