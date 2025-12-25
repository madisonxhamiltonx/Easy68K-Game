*-----------------------------------------------------------
* Title      : Equates file
* Written by : Madison Hamilton
* Date       : 01/31/2025
* Description:
*-----------------------------------------------------------
*SCREEN
Screen_Width                EQU     900
Screen_Height               EQU     900
SET_SCREEN_SIZE             EQU     33

*DRAWNING
PEN_COLOR                   EQU     80
DRAW_PIXEL                  EQU     82
DRAW_LINE                   EQU     84
SET_FILL_COLOR              EQU     81
DRAW_RECT                   EQU     87
SET_PEN_WIDTH               EQU     93

* Doublle buffering
DOUBLE_BUFFERING            EQU     92
DOUBLE_BUFF_ON              EQU     17
DISPLAY_SCREEN              EQU     94

*Keyboard echo
KEYBOARD_ECHO               EQU     12
TURN_OFF_KEYBOARD_ECHO      EQU     0
DISPLAY_STRING              EQU     14
CLEAR_SCREEN                EQU     11
CLEAR_SCREEN_CODE           EQU     $FF00

*FONT
SET_FONT_PROPERTIES         EQU     21
FONT_TERMINAL               EQU     2
FONT_SIZE                   EQU     30
FONT_SIZE_TILES             EQU     40
THREE_DIGIT_FONT_SIZE       EQU     37
FOUR_DIGIT_FONT_SIZE       EQU     35
INSTRUCTION_FONT_SIZE       EQU     9
NO_FONT_STYLE               EQU     0
BOLD_FONT_STYLE             EQU     1
DRAW_STRING                 EQU     95      ;certain x,y coord

*COLORS
WHITE                       EQU     $00FFFFFF        
RED                         EQU     $000000FF 
BLACK                       EQU     $00000000
PINK                        EQU     $00FF00FF
LGTYELLOW                   EQU     $00A3E9FF ;(tile 4)
ORANGE                      EQU     $00478FFF ;(tile 8)
MAROON                      EQU     $003030C0 ;(tile 32)
LGTRED                      EQU     $004040FF ;(tile 16)
NAVY                        EQU     $00C08000
PURPLE                      EQU     $00B000B0
GREEN                       EQU     $0080C080
LIME                        EQU     $0000FF00
BLUE                        EQU     $00FF8080
INDIGO                      EQU     $00A080C0
TEAL                        EQU     $B3E5FC00
LGTPINK                     EQU     $00FF80FF
AQUA                        EQU     $00FFFF00

**TILE COLORS**
TAN                         EQU     $00B6C7CA ;(tile 2)



*Keys
S_KEYCODE                   EQU     'S'
P_KEYCODE                   EQU     'P'
E_KEYCODE                   EQU     'E'
ESC_KEYCODE                 EQU      $1B
READ_CHAR_FROM_KEYBOARD     EQU      5
KEY_INPUT_TASK              EQU      19


*CONTROLS
KEYCODE_UP                  EQU $26
KEYCODE_DOWN                EQU $28
KEYCODE_LEFT                EQU $25
KEYCODE_RIGHT               EQU $27

*TILE COLORS
Tile4_COLOR                      EQU     $00C4EBEF ;(tile 4)
Tile8_COLOR                      EQU     $005890FF ;(tile 8)
Tile16_COLOR                     EQU     $0047A9FF ;(tile 16)     
Tile32_COLOR                     EQU     $006060EE ;(tile 32)
Tile64_COLOR                     EQU     $000000FF ;(tile 64)
Tile128_COLOR                    EQU     $0046FCFF ;(tile 128)
Tile256_COLOR                    EQU     $00A3FAFF ;(tile 256)
Tile512_COLOR                    EQU     $0001A7FF ;(tile 512)
Tile1024_COLOR                   EQU     $0013C9FF ;(tile 1024)                   
Tile2048_COLOR                   EQU     $00A3B6FF ;(tile2048



****SOUND****
PLAY_MUSIC_ONCE         equ 0
MUSIC_TO_MEMORY_TASK    equ 74
PLAY_MUSIC_TASK         equ 77
TITLE_SCREEN_MUSIC      equ 2 
TILE_MOVE               equ 2
GAME_OVER               EQU 2
SUCCESS_WIN             EQU 2
TitleScreenNoise  dc.b    'TitleScreenNoise.wav',0
MoveTileNoise     dc.b    'MoveTileNoise.wav',0
GameOverNoise     dc.b    'Losing.wav',0
SuccessNoise      dc.b    'SuccessNoise.wav',0





















*~Font name~Courier New~
*~Font size~15~
*~Tab type~1~
*~Tab size~4~
