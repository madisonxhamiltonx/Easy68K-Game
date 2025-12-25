*-----------------------------------------------------------
* Title      : Tile positions & Game Grid Table
* Written by : Madison Hamilton
* Date       : 02/8/25
* Description: This file stores my tile positions for my grid.
*              It also stores my GameGridArray which is my table 
*                representing my 4x4 grid.
*              I can index and draw a rect instead of manually.
*-----------------------------------------------------------
Tile0    DC.W 200,200,310,310    ; Tile 0  (Row 1, Col 1)
Tile1    DC.W 330,200,440,310    ; Tile 1  (Row 1, Col 2)
Tile2    DC.W 460,200,565,310    ; Tile 2  (Row 1, Col 3)
Tile3    DC.W 585,200,700,310    ; Tile 3  (Row 1, Col 4)
   
Tile4    DC.W 200,330,310,440    ; Tile 4  (Row 2, Col 1)
Tile5    DC.W 330,330,440,440    ; Tile 5  (Row 2, Col 2)
Tile6    DC.W 460,330,565,440    ; Tile 6  (Row 2, Col 3)
Tile7    DC.W 585,330,700,440    ; Tile 7  (Row 2, Col 4)
    
Tile8    DC.W 200,460,310,570    ; Tile 8  (Row 3, Col 1)
Tile9    DC.W 330,460,440,570    ; Tile 9  (Row 3, Col 2)
Tile10   DC.W 460,460,565,570    ; Tile 10 (Row 3, Col 3)
Tile11   DC.W 585,460,700,570    ; Tile 11 (Row 3, Col 4)
    
Tile12   DC.W 200,590,310,700    ; Tile 12 (Row 4, Col 1)
Tile13   DC.W 330,590,440,700    ; Tile 13 (Row 4, Col 2)
Tile14   DC.W 460,590,565,700    ; Tile 14 (Row 4, Col 3)
Tile15   DC.W 585,590,700,700    ; Tile 15 (Row 4, Col 4)




ColumnOffsetTable:
    dc.w  0,   8,  16,  24   ; Column 1 ? Tile0, Tile4, Tile8, Tile12
    dc.w  2,  10,  18,  26   ; Column 2 ? Tile1, Tile5, Tile9, Tile13
    dc.w  4,  12,  20,  28   ; Column 3 ? Tile2, Tile6, Tile10, Tile14
    dc.w  6,  14,  22,  30   ; Column 4 ? Tile3, Tile7, Tile11, Tile15

BackwardsColumnOffsetTable
    dc.w    24, 16, 8, 0
    dc.w    26, 18, 10, 2
    dc.w    28, 20, 12, 4
    dc.w    30, 22, 14, 6

*GameGridPos stores coordinates of where the tiles need to be drawn to the screen.
*DOES NOT TRACK THE LOGIC FOR THE GAME (ONLY THE COORDS)
GameGridPos
                dc.l    Tile0, Tile1, Tile2, Tile3
                dc.l    Tile4, Tile5, Tile6, Tile7
                dc.l    Tile8, Tile9, Tile10, Tile11
                dc.l    Tile12, Tile13, Tile14, Tile15
                
GameGrid       dcb.w   16,0 ;define constant block


PreviousGameGrid dcb.w  16,0 ; Stores previous game grid

*Spawn a tile:
*SpawnTwoTiles picks an empty position from GameGrid.
*It then fetches the correct X, Y position from GameGridPos to draw the tile.

*Check GameGrid to see which tiles are empty
*Use GameGridPos to update the new X, Y position.                

* GameGrid- ensures we dont place a tile on an occupied space.
* GameGridPos- gives us X,Y coordinates to draw the tile in the pos on the board.                
MergeTable  dc.w        0, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048   


TileOffsetTable:
    dc.w    0, 2, 4, 6           ; Row 1 (Tile0, Tile1, Tile2, Tile3)
    dc.w    8, 10, 12, 14        ; Row 2 (Tile4, Tile5, Tile6, Tile7)
    dc.w    16, 18, 20, 22       ; Row 3 (Tile8, Tile9, Tile10, Tile11)
    dc.w    24, 26, 28, 30       ; Row 4 (Tile12, Tile13, Tile14, Tile15)


BackwardsTileOffsetTable
    dc.w    6, 4, 2, 0
    dc.w    14, 12, 10, 8
    dc.w    22, 20, 18, 16
    dc.w    30, 28, 26, 24 
    















*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
