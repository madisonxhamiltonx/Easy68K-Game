*-----------------------------------------------------------
* Title      : Clear GameGrid
* Written by : Madison Hamilton
* Date       : 02/28/25
* Description: Clears GameGrid for new Game
*-----------------------------------------------------------
ClearGameGrid:
    lea     GameGrid,a0
    move.w  #15,d0
    
ClearGameGridLoop:
    clr.w   (a0)
    addq.l  #2,a0
    dbra    d0,ClearGameGridLoop
    rts


*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
