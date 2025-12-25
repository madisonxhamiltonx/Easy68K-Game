*-----------------------------------------------------------
* Title      : Move tiles again
* Written by : Madison Hamilton
* Date       : 03/03/25
* Description: Moves the tiles to the desired direction after they merge
*-----------------------------------------------------------
MoveRightAgain:
    lea     GameGrid,a0            ; Load the game grid
    lea     TileOffsetTable,a1     ; Load offset table
    moveq   #3,d7                  ; Loop through 4 rows
AgainRightRowLoop:
    move.l  a1,a2                  ; Saving the current rows offset pointer
    move.w  (a1),d5                ; Get the start offset of the current row
    addq.w  #8,d5                  ; Calculate next row’s start offset
    moveq   #3,d4                  ; Process 4 tiles per row
AgainShiftRightLoop:
    lea     (a2),a1                ; HUH reset to current rows start offset
    moveq   #3,d3                  ; Process 4 tiles per row (indexing from Tile0 ? Tile3)
AgainTileRightLoop:
    move.w  (a1),d2                ; Load offset of the current tile
    move.w  (a0,d2),d0             ; Get the tile value from GameGrid
    tst.w   d0                     ; Check if the tile is empty
    beq     SkipTile_RightAgain        ; If empty, skip processing
     ; Don't go past the row boundary
    move.w  d2,d1                  ; Copy current tile offset
    addq.w  #2,d1                  ; Get the offset of the next tile in row
    cmp.w   d5,d1                  ; Check if next offset is in the same row
    bge     SkipTile_RightAgain        ; If at row end, do not move
        
AgainCheckShiftRight:    
    move.w  (a0,d1),d6             ; Load the next tile's value
    cmp.w   #0,d6                  ; Check if the next tile is empty
    bne     SkipTile_RightAgain        ; If not empty, skip movement  
    ; Move tile right
    move.w  d0,(a0,d1)             ; Move tile to the right position
    clr.w   (a0,d2)                ; Clear the original tile
SkipTile_RightAgain:
    addq.l  #2,a1                  ; Move to the next tile offset
    dbra    d3,AgainTileRightLoop       ; Process all tiles in the row
    dbra    d4,AgainShiftRightLoop      ; Do 3 passes per row for full movement
    ; Move to next row
    addq.l  #8,a2                  ; Move to the next row’s start offset
    dbra    d7,AgainRightRowLoop        ; Repeat for all 4 rows
    rts

***************************************************
AgainMoveLeft:
    lea     GameGrid, a0                       ; Load the game grid
    lea     BackwardsTileOffsetTable,a1        ; Load offset table
    moveq   #3,d7                              ; Loop through 4 rows
AgainLeftRowLoop:
   move.l   a1,a2                   START OF ROW OFFSET IN A1
    move.w  (a1),d6                 ; Last tils offset
    move.w  6(a1),d5                ; start tile offset              
    moveq   #3,d4                   ; Process 3 passes per row for full movement
AgainLeftShiftLoop:
    lea     (a2),a1                ; Reset to the current row's start offset
    move.w   #3, d3                  ; Process 4 tiles per row (Tile3 to Tile0)
AgainTileLeftLoop:
    move.w  (a1),d2                ; Load offset of the current tile
    move.w  (a0,d2),d0             ; Get the tile value from GameGrid
    cmp.w   #0, d0                   ; Check if the tile is empty
    beq     SkipTile_LeftAgain            ; If empty, skip processing
    ; Ensure we don't go past the row boundary (prevent moving up/down)
    move.w  d2, d1                   ; Copy current tile offset
    sub.w   #2, d1                   ; Get the offset of the previous tile in row (moving left)
    cmp.w   d5, d1                  ; Check if at row start
    blt     SkipTile_LeftAgain            ; If at row start, do not move
    move.w  (a0, d1), d6             ; Load the previous tile's value
    cmp.w   #0, d6                   ; Check if the previous tile is empty
    bne     SkipTile_LeftAgain            ; If not empty, skip movement
    ; Move tile left
    move.w  d0, (a0, d1)             ; Move tile to the left position
    clr.w   (a0, d2)                 ; Clear the original tile
SkipTile_LeftAgain:
    add.w  #2,a1                 ; Move to the previous tile offset   
    dbra    d3, AgainTileLeftLoop        ; Process all tiles in the row
    dbra    d4, AgainLeftShiftLoop       ; Do 3 passes per row for full movement
    ; Move to next row
    add.w   #8, a2                   ; Move to the next row’s start offset
    dbra    d7, AgainLeftRowLoop         ; Repeat for all 4 rows
    rts
***************************
AgainMoveDown:
    lea     GameGrid,a0             ; Load the game grid
    lea     ColumnOffsetTable,a1    ; Load column offset table
    moveq   #3,d7                   ; Loop through 4 columns
AgainDownColumnLoop:
    move.l  a1,a2                   ; Save the current column's offset pointer
    move.w  6(a1),d5                ; Get the last tile's offset in this column (bottom tile)
    addq.w  #8,d5
    move.w  (a1),d6                 ; Get the first tile's offset in this column (top tile)
    moveq   #3,d4                   ; Process 3 passes per column for full movement
AgainDownShiftDownLoop:
    lea     (a2),a1                 ; Reset to the current column's start offset
    moveq   #3,d3                   ; Start from bottom row (Tile12 ? Tile0)
AgainDownTileDownLoop:
    move.w  (a1),d2                 ; load offset ofcurrent tile
    move.w  (a0,d2),d0              ; Get the tile value from GameGrid
    cmp.w   #0,d0                   ; Check if the tile is empty
    beq     SkipTile_DownAgain           ; If empty, skip processing
    ; Ensure we don't go past the column boundary
    move.w  d2,d1                   ; Copy current tile offset
    addq.w  #8,d1                   ; Get the offset of the tile below (moving down)
    cmp.w   d5,d1                   ; Check if at column bottom
    bge     SkipTile_DownAgain           ; If at column bottom, do not move
    move.w  (a0, d1),d6             ; Load the tile value below
    cmp.w   #0,d6                   ; Check if the below tile is empty
    bne     SkipTile_DownAgain          ; If not empty, skip movement

    ; Move tile down
    move.w  d0,(a0,d1)              ; Move tile to the downward position
    clr.w   (a0,d2)                 ; Clear the original tile
SkipTile_DownAgain:
    addq.w  #2,a1
    dbra    d3,AgainDownTileDownLoop         ; Loop for remaining tiles in column
    dbra    d4,AgainDownShiftDownLoop        ; Do 3 passes per column for full movement
    ; Move to next column
    addq.l  #8,a2                   ; Move to the next column’s start offset
    dbra    d7,AgainDownColumnLoop           ; Repeat for all 4 columns
    rts  

***********************************
AgainMoveUp:
    lea     GameGrid,a0                     ; Load the game grid
    lea     BackwardsColumnOffsetTable, a1  ; Load column offset table
    moveq   #3,d7                           ; Loop through 4 columns (0-3)
AgainColumnLoop_Up:
    move.l  a1,a2                           ; Save the current column's offset pointer
    move.w  (a1),d5                         ; Get the last tile's offset in this column (bottom tile)
    move.w  6(a1),d6  
    moveq   #3,d4                           ; Process 3 passes per column for full movement
AgainShiftUpLoop:
    lea     (a2),a1                         ; Reset to the current column's start offset
    moveq   #3,d3                           ; Start from bottom row (Tile12 ? Tile0)
AgainTileUpLoop:
    move.w  (a1),d2                         ; Load offset of the current tile
    move.w  (a0,d2),d0                      ; Get the tile value from GameGrid
    cmp.w   #0,d0                           ; Check if the tile is empty
    beq     SkipTile_UpAgain                    ; If empty, skip processing
    ; Ensure we don't go past the column boundary
    move.w  d2,d1                           ; Copy current tile index
    sub.w   #8,d1                           ; Move up (previous row)
    cmp.w   d6,d1                           ; If past row 3, don't move
    blt     SkipTile_UpAgain                     
    move.w  (a0,d1),d6                      ; Load offset of tile above
    cmp.w   #0,d6                           
    bne     SkipTile_UpAgain                    ; If tile above is occupied, skip movement
    ; Move tile up
    move.w  d0,(a0,d1)                      ; Move tile to the upward position
    clr.w   (a0,d2)                         ; Clear the original tile
SkipTile_UpAgain:
    addq.w  #2,a1
    dbra    d3,AgainTileUpLoop                   ; Loop for remaining tiles in column                
    dbra    d4,AgainShiftUpLoop                  ; Do 3 passes per column for full movement
    ; Move to next column
    add.w   #1,a2                           ; Move to the next column’s start offset
    dbra    d7,AgainColumnLoop_Up
    rts









*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
