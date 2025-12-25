*-----------------------------------------------------------
* Title      : Check Move
* Written by : Madison Hamilton
* Date       : 02/26/2025
* Description: Checks if a move occured from previous input.
*-----------------------------------------------------------
CheckMove:
    lea         GameGrid,a0
    lea         PreviousGameGrid,a1
    move.w      #15,d7                  ; Num of tiles
    move.w      #0,d0                   ; Defaulting to no move happened
CompareLoop:
    move.w      (a0),d1                 ; Contents of a0
    cmp.w       (a1),d1                 ; Comparing to contents of a1 (Previous grid)
    bne         MoveDetected   
    add.w       #2,a0
    add.w       #2,a1
    dbra        d7,CompareLoop
    rts   
MoveDetected:
    move.w      #1,d0                   ; Sets movement flag
    jsr         InitMoveAudio
    rts




*~Font name~Courier New~
*~Font size~13~
*~Tab type~1~
*~Tab size~4~
