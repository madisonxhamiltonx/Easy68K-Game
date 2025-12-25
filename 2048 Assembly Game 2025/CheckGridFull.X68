*-----------------------------------------------------------
* Title      : Check Full
* Written by : Madison Hamilton
* Date       : 02/20/25
* Description: Checksa if there are anymore empty spaces in the grid.
*-----------------------------------------------------------
CheckGameOver:
    lea     GameGrid,a0
    move.w  #15,d7
    
CheckLoop:
    move.w  (a0),d0
    cmp.w   #0,d0
    beq     GridNotFull

    add.l   #2,a0
    dbra    d7,CheckLoop
    
    move.b  #1,d0
    rts
    
    
CheckAdj:
    LEA     GameGrid,a0
    move.w #3,d7
  
RowAdjLoop:
    move.w   #3,d6
    
ColumnAdjLoop:
    move.w  (a0),d0
    cmp.w   #0,d0
    beq     GridNotFull
    
    cmp.w   #3,d6
    beq     CheckAdjLeft
    move.w  2(a0),D1
    cmp.w   d0,d1
    beq     GridNotFull
    
CheckAdjLeft:
    cmp.w   #3,d7
    beq     CheckNextTile
    move.w  8(a0),d1
    cmp.w   d0,d1
    beq     GridNotFull
    
CheckNextTile:
    add.l   #2,a0
    dbra    d6, ColumnAdjLoop
    dbra    d7, RowAdjLoop
    
    move.b  #1,d0
    rts
    


GridNotFull:
    move.w  #0,d0
    rts










*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
