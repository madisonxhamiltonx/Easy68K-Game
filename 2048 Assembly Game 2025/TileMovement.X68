*-----------------------------------------------------------
* Title      : Tile Movement
* Written by : Madison Hamilton
* Date       : 02/18/25
* Description: Deals with user input and moves tile values in memory.
*-----------------------------------------------------------
PressKeys:
    jsr     StorePreviousGrid
    move.b  #KEY_INPUT_TASK,d0
    move.l  #$26282527,d1
    trap    #15
    andi.l  #$FFFFFFFF,d1
    beq     NoInput
    
    move.b  HAVE_HAD_NO_INPUT,d0    ;What would happen if I comment
    beq     AroundNoInput           ;these two lines out? ANSWER:BAD STUFF
    move.b  #0,HAVE_HAD_NO_INPUT

    cmp.b   #$FF,d1  ;27
    beq     MoveRight
    
    lsr.l   #8,d1
    cmp.b   #$FF,d1  ;25
    beq     MoveLeft
    
    lsr.l   #8,d1
    cmp.b   #$FF,d1  ;28
    beq     MoveDown
    
    lsr.l   #8,d1
    cmp.b   #$FF,d1  ;26
    beq     MoveUp      
NoInput:
    move.b  #1,HAVE_HAD_NO_INPUT     
AroundNoInput: 
     rts    
**********MOVE ALL TILES RIGHT**********
MoveRight:
    lea     GameGrid,a0            ; Load the game grid
    lea     TileOffsetTable,a1     ; Load offset table
    moveq   #3,d7                  ; Loop through 4 rows
RightRowLoop:
    move.l  a1,a2                  ; Saving the current rows offset pointer
    move.w  (a1),d5                ; Get the start offset of the current row
    addq.w  #8,d5                  ; Calculate next row’s start offset
    moveq   #3,d4                  ; Process 4 tiles per row
ShiftRightLoop:
    lea     (a2),a1                ; HUH reset to current rows start offset
    moveq   #3,d3                  ; Process 4 tiles per row (indexing from Tile0 ? Tile3)
TileRightLoop:
    move.w  (a1),d2                ; Load offset of the current tile
    move.w  (a0,d2),d0             ; Get the tile value from GameGrid
    tst.w   d0                     ; Check if the tile is empty
    beq     SkipTile_Right         ; If empty, skip processing
     ; Don't go past the row boundary
    move.w  d2,d1                  ; Copy current tile offset
    addq.w  #2,d1                  ; Get the offset of the next tile in row
    cmp.w   d5,d1                  ; Check if next offset is in the same row
    bge     SkipTile_Right         ; If at row end, do not move    
CheckShiftRight:    
    move.w  (a0,d1),d6             ; Load the next tile's value
    cmp.w   #0,d6                  ; Check if the next tile is empty
    bne     SkipTile_Right         ; If not empty, skip movement  
    ; Move tile right
    move.w  d0,(a0,d1)             ; Move tile to the right position
    clr.w   (a0,d2)                ; Clear the original tile
SkipTile_Right:
    addq.l  #2,a1                  ; Move to the next tile offset
    dbra    d3,TileRightLoop       ; Process all tiles in the row
    dbra    d4,ShiftRightLoop      ; Do 3 passes per row for full movement
    ; Move to next row
    addq.l  #8,a2                  ; Move to the next row’s start offset
    dbra    d7,RightRowLoop        ; Repeat for all 4 rows
    jsr     MergeTilesRight
    jsr     MoveRightAgain  
    bra     AroundNoInput   
*********MOVE ALL TILES LEFT**********
MoveLeft:
    lea     GameGrid, a0                       ; Load the game grid
    lea     BackwardsTileOffsetTable,a1        ; Load offset table
    moveq   #3,d7                              ; Loop through 4 rows
LeftRowLoop:
   move.l   a1,a2                   START OF ROW OFFSET IN A1
    move.w  (a1),d6                 ; Last tils offset
    move.w  6(a1),d5                ; start tile offset              
    moveq   #3,d4                   ; Process 3 passes per row for full movement
LeftShiftLoop:
    lea     (a2),a1                ; Reset to the current row's start offset
    move.w   #3, d3                  ; Process 4 tiles per row (Tile3 to Tile0)
TileLeftLoop:
    move.w  (a1),d2                ; Load offset of the current tile
    move.w  (a0,d2),d0             ; Get the tile value from GameGrid
    cmp.w   #0, d0                   ; Check if the tile is empty
    beq     SkipTile_Left            ; If empty, skip processing
    ; Ensure we don't go past the row boundary (prevent moving up/down)
    move.w  d2, d1                   ; Copy current tile offset
    sub.w   #2, d1                   ; Get the offset of the previous tile in row (moving left)
    cmp.w   d5, d1                  ; Check if at row start
    blt     SkipTile_Left            ; If at row start, do not move
    move.w  (a0, d1), d6             ; Load the previous tile's value
    cmp.w   #0, d6                   ; Check if the previous tile is empty
    bne     SkipTile_Left            ; If not empty, skip movement
    ; Move tile left
    move.w  d0, (a0, d1)             ; Move tile to the left position
    clr.w   (a0, d2)                 ; Clear the original tile
SkipTile_Left:
    add.w  #2,a1                 ; Move to the previous tile offset   
    dbra    d3, TileLeftLoop        ; Process all tiles in the row
    dbra    d4, LeftShiftLoop       ; Do 3 passes per row for full movement
    ; Move to next row
    add.w   #8, a2                   ; Move to the next row’s start offset
    dbra    d7, LeftRowLoop         ; Repeat for all 4 rows
    jsr     MergeTilesLeft
    jsr     AgainMoveLeft
    bra     AroundNoInput 
**********MOVE ALL TILES DOWN**********
MoveDown:
    lea     GameGrid,a0             ; Load the game grid
    lea     ColumnOffsetTable,a1    ; Load column offset table
    moveq   #3,d7                   ; Loop through 4 columns
ColumnLoop:
    move.l  a1,a2                   ; Save the current column's offset pointer
    move.w  6(a1),d5                ; Get the last tile's offset in this column (bottom tile)
    addq.w  #8,d5
    move.w  (a1),d6                 ; Get the first tile's offset in this column (top tile)
    moveq   #3,d4                   ; Process 3 passes per column for full movement
ShiftDownLoop:
    lea     (a2),a1                 ; Reset to the current column's start offset
    moveq   #3,d3                   ; Start from bottom row (Tile12 ? Tile0)
TileDownLoop:
    move.w  (a1),d2                 ; load offset ofcurrent tile
    move.w  (a0,d2),d0              ; Get the tile value from GameGrid
    cmp.w   #0,d0                   ; Check if the tile is empty
    beq     SkipTile_Down           ; If empty, skip processing
    ; Ensure we don't go past the column boundary
    move.w  d2,d1                   ; Copy current tile offset
    addq.w  #8,d1                   ; Get the offset of the tile below (moving down)
    cmp.w   d5,d1                   ; Check if at column bottom
    bge     SkipTile_Down           ; If at column bottom, do not move
    move.w  (a0, d1),d6             ; Load the tile value below
    cmp.w   #0,d6                   ; Check if the below tile is empty
    bne     SkipTile_Down           ; If not empty, skip movement

    ; Move tile down
    move.w  d0,(a0,d1)              ; Move tile to the downward position
    clr.w   (a0,d2)                 ; Clear the original tile
SkipTile_Down:
    addq.w  #2,a1
    dbra    d3,TileDownLoop         ; Loop for remaining tiles in column
    dbra    d4,ShiftDownLoop        ; Do 3 passes per column for full movement
    ; Move to next column
    addq.l  #8,a2                   ; Move to the next column’s start offset
    dbra    d7,ColumnLoop           ; Repeat for all 4 columns
    jsr     MergeTilesDown
    jsr     AgainMoveDown
    bra     AroundNoInput        
**********MOVE ALL TILES UP**********
MoveUp:
    lea     GameGrid,a0                     ; Load the game grid
    lea     BackwardsColumnOffsetTable, a1  ; Load column offset table
    moveq   #3,d7                           ; Loop through 4 columns (0-3)
ColumnLoop_Up:
    move.l  a1,a2                           ; Save the current column's offset pointer
    move.w  (a1),d5                         ; Get the last tile's offset in this column (bottom tile)
    move.w  6(a1),d6  
    moveq   #3,d4                           ; Process 3 passes per column for full movement
ShiftUpLoop:
    lea     (a2),a1                         ; Reset to the current column's start offset
    moveq   #3,d3                           ; Start from bottom row (Tile12 ? Tile0)
TileUpLoop:
    move.w  (a1),d2                         ; Load offset of the current tile
    move.w  (a0,d2),d0                      ; Get the tile value from GameGrid
    cmp.w   #0,d0                           ; Check if the tile is empty
    beq     SkipTile_Up                     ; If empty, skip processing
    ; Ensure we don't go past the column boundary
    move.w  d2,d1                           ; Copy current tile index
    sub.w   #8,d1                           ; Move up (previous row)
    cmp.w   d6,d1                           ; If past row 3, don't move
    blt     SkipTile_Up                     
    move.w  (a0,d1),d6                      ; Load offset of tile above
    cmp.w   #0,d6                           
    bne     SkipTile_Up                     ; If tile above is occupied, skip movement
    ; Move tile up
    move.w  d0,(a0,d1)                      ; Move tile to the upward position
    clr.w   (a0,d2)                         ; Clear the original tile
SkipTile_Up:
    addq.w  #2,a1
    dbra    d3,TileUpLoop                   ; Loop for remaining tiles in column                
    dbra    d4,ShiftUpLoop                  ; Do 3 passes per column for full movement
    ; Move to next column
    add.w   #1,a2                           ; Move to the next column’s start offset
    dbra    d7,ColumnLoop_Up                ; Repeat for all 4 columns
    jsr     MergeTilesUp
    jsr     AgainMoveUp
    bra     AroundNoInput 

Two_Num_Text          dc.b '2',0
Four_Text             dc.b '4',0
Eight_Text            dc.b '8',0
Sixteen_Text          dc.b '16',0
ThirtyTwo_Text        dc.b '32',0
SixtyFour_Text        dc.b '64',0
OneTwentyEight_Text   dc.b '128',0
TwoFiftySix_Text      dc.b '256',0
FiveTwelve_Text       dc.b '512',0
OneZeroTwoFour_Text   dc.b '1024',0
TwoZeroFourEight_Text dc.b '2048',0


HAVE_HAD_NO_INPUT       ds.b        1
Buffer                  ds.l        1



































*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
