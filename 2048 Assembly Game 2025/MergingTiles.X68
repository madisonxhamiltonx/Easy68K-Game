*-----------------------------------------------------------
* Title      : Merging
* Written by : Madison Hamilton
* Date       : 02/20/25
* Description: Handles all merging for the tiles
*-----------------------------------------------------------
MergeTilesRight:
    lea     GameGrid,a0            ; Load the game grid
    lea     BackwardsTileOffsetTable,a1     ; Load offset table
    moveq   #3,d7                  ; Loop through 4 rows
          
MergeRowLoopRight
    move.l  a1,a2
    MOVE.L  (A1),D5
    ADD.W   #8,D5                   ; NEXT ROWS OFFSET POINTER
    moveq   #3,d4                   ;Process  merges across 3 tile pairs
MergeRightShiftLoop:
    lea     (a2),a1
    moveq   #3,d3
       
MergeTileLoopRight:
    move.w  (a1),d2                 ;loading offset of tile
    move.w  (a0,d2),d0              ; get tile value from gamegrid
    tst.w   d0                      ; if empty dont merge
    beq     SkipMergeRight          
    
    move.w  d2,d1                   ; copy current tile offset
    addq.w  #2,d1                   ; check rightward tile
    cmp.w   D5,D1                 ;Ensurewithing row boundary 
    bge     SkipMergeRight
 
    move.w  (a0,d1),d6
    cmp.w   d0,d6
    bne     SkipMergeRight
              
    ;MERGING LOGIC
    add.w   d0,(a0,d1)          ; merge tile
    clr.w   (a0,d2)             ;clr og tile        
SkipMergeRight:
    addq.l  #2,a1
    dbra    d3,MergeTileLoopRight
    dbra    d4,MergeRightShiftLoop   
    add.l   #8,a2
    dbra    d7,MergeRowLoopRight
    rts
****************************************************************  
MergeTilesLeft:
    lea     GameGrid, a0                       ; Load the game grid
    lea     BackWardsTileOffsetTable,a1        ; Load offset table
    moveq   #3,d7                              ; Loop through 4 rows
MergeRowLoopLeft:
    move.l   a1,a2                   START OF ROW OFFSET IN A1
    move.w  (a1),d6                 ; Last tils offset
    move.w  6(a1),d5                ; start tile offset              
    moveq   #3,d4                   ; Process 3 passes per row for full movement
MergeLeftShiftLoop:
    lea     (a2),a1
    moveq   #3,d3
MergeTileLoopLeft:
    move.w  (a1),d2                ; Load offset of the current tile
    move.w  (a0,d2),d0             ; Get the tile value from GameGrid
    tst.w   d0                     ; Check if the tile is empty
    beq     SkipMergeLeft        ; If empty, skip processing

    move.w  d2, d1                   ; Copy current tile offset
    sub.w   #2, d1                   ; Get the offset of the previous tile in row (moving left)
    cmp.w   d5, d1                  ; Check if at row start
    
    blt     SkipMergeLeft     ;Zf at row start, do not move
    move.w  (a0,d1),d6
    cmp.w   d0,d6
    
    bne     SkipMergeLeft   
    add.w   d0,(a0,d1)          ; merge tile
    clr.w   (a0,d2)             ;clr og tile    
SkipMergeLeft:
    addq.l  #2,a1
    dbra    d3,MergeTileLoopLeft
    dbra    d4,MergeLeftShiftLoop
    
    add.l   #8,a2
    dbra    d7,MergeRowLoopLeft
    rts
***************************************************************
MergeTilesDown:
    lea     GameGrid,a0             ; Load the game grid
    lea     ColumnOffsetTable,a1    ; Load column offset table
    moveq   #3,d7                   ; Loop through 4 columns
MergeColumnLoopDown:
    move.l  a1,a2                   ; Save the current column's offset pointer
    move.w  6(a1),d5                ; Get the last tile's offset in this column (bottom tile)
    addq.w  #8,d5
    move.w  (a1),d6                 ; Get the first tile's offset in this column (top tile)
    moveq   #3,d4                   ; Process 3 passes per column for full movement
MergeDownShiftLoop:
    lea     (a2),a1                 ; Reset to the current column's start offset
    moveq   #3,d3          

MergeTileLoopDown:
    move.w  (a1),d2                ; Load offset of the current tile
    move.w  (a0,d2),d0             ; Get the tile value from GameGrid
    tst.w   d0                     ; Check if the tile is empty
    beq     SkipMergeDown        ; If empty, skip processing

    move.w  d2,d1                   ; Copy current tile offset
    addq.w  #8,d1                   ; Get the offset of the tile below (moving down)
    cmp.w   d5,d1                   ; Check if at column bottom
    bge     SkipMergeDown    ;If at column bottom, do not move

    move.w  (a0, d1),d6             ; Load the tile value below
    cmp.w   d0,d6 
    bne     SkipMergeDown  ;If not empty, skip movement    
    add.w   d0,(a0,d1)          ; merge tile
    clr.w   (a0,d2)             ;clr og tile   
SkipMergeDown:
    addq.l  #2,a1
    dbra    d3,MergeTileLoopDown
    dbra    d4,MergeDownShiftLoop
    add.l   #8,a2
    dbra    d7,MergeColumnLoopDown
    rts
*************************************
MergeTilesUp:
    lea     GameGrid,a0                     ; Load the game grid
    lea     BackwardsColumnOffsetTable, a1  ; Load column offset table
    moveq   #3,d7      
MergeColumnLoopUp:
    move.l  a1,a2                           ; Save the current column's offset pointer
    move.w  (a1),d5                         ; Get the last tile's offset in this column (bottom tile)
    move.w  6(a1),d6  
    moveq   #3,d4             
MergeUpShiftColumnLoop:
    lea     (a2),a1                         ; Reset to the current column's start offset
    moveq   #3,d3   

MergeTileUpLoop:
    move.w  (a1),d2                         ; Load offset of the current tile
    move.w  (a0,d2),d0                      ; Get the tile value from GameGrid
    cmp.w   #0,d0                           ; Check if the tile is empty
    beq     SkipMergeUp   

    move.w  d2,d1                           ; Copy current tile index
    sub.w   #8,d1                           ; Move up (previous row)
    cmp.w   d6,d1                           ; If past row 3, don't move
    blt     SkipMergeUp 
                
    move.w  (a0,d1),d5                      ; Load offset of tile above
    cmp.w   d0,d5
    bne     SkipMergeUp

    add.w   d0,(a0,d1)          ; merge tile
    clr.w   (a0,d2)             ;clr og tile          

SkipMergeUp:
    addq.l  #2,a1
    dbra    d3,MergeTileUpLoop
    dbra    d4,MergeUpShiftColumnLoop
    add.l   #1,a2
    dbra    d7,MergeColumnLoopUp 
    rts     












*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
