*-----------------------------------------------------------
* Title      : Previous Grid
* Written by : Madison Hamilton
* Date       : 02/25/2025
* Description: Thsi file stores the Previous states GameGrid
*-----------------------------------------------------------
StorePreviousGrid:
    lea         GameGrid,a0
    lea         PreviousGameGrid,a1
    move.w      #15,d7   
StoreLoop:  
    move.w      (a0),(a1)               ; Copy tile from GameGrid to PrevGG
    add.w       #2,a0
    add.w       #2,a1
    dbra        d7, StoreLoop
    rts  

*~Font name~Courier New~
*~Font size~13~
*~Tab type~1~
*~Tab size~4~
