*-----------------------------------------------------------
* Title      : Clear Old Tiles
* Written by : Madison Hamilton
* Date       : 02/19/25
* Description: This file clears the old tiles position when the user presses an arrow key.
*-----------------------------------------------------------
ClearOldTiles:
    lea     GameGrid, a0          ; Load game grid
    lea     GameGridPos, a1       ; Load tile position array
    moveq   #15, d7               ; Loop through all 16 tiles
ClearLoop:
    move.w  (a0),d0              ; Get tile value from GameGrid
    cmp.w   #0,d0                ; If empty, clear the tile
    beq     ClearTile
    bra     SkipClear              ; Skip clearing if tile is not empty
ClearTile:
    move.l  (a1),a2              ; Get tile position from GameGridPos
    cmp.l   #0,a2                ; If invalid position, skip
    beq     SkipClear
    move.l  #BLACK,d1
    move.b  #PEN_COLOR,d0
    trap    #15
    move.l  #BLACK, D1            ; Set fill color to BLACK (erase tile)
    move.b  #SET_FILL_COLOR, d0
    trap    #15
    move.w  (a2),d1              ; Left X
    move.w  2(a2),d2             ; Upper Y
    move.w  4(a2),d3             ; Right X
    move.w  6(a2),d4             ; Lower Y
    move.b  #DRAW_RECT,d0
    trap    #15                    ; Clear the old tile
SkipClear:
    addq.l  #2,a0                ; Move to the next tile value in GameGrid
    addq.l  #4,a1                ; Move to the next tile position in GameGridPos
    dbra    d7, ClearLoop         ; Repeat for all tiles
    rts







*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
