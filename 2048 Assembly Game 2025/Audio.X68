*-----------------------------------------------------------
* Title      : Audio
* Written by : Madison Hamilton
* Date       : 02/25/25
* Description: Deals with all sound effects.
*-----------------------------------------------------------
* adds game audio file to directX sound memory
*-----------------------------------------------------
InitTitleAudio:
    lea         TitleScreenNoise, a1
    move.b      #MUSIC_TO_MEMORY_TASK, d0
    move.l      #TITLE_SCREEN_MUSIC, d1
    trap        #15
    rts
InitMoveAudio:   
    lea         MoveTileNoise, a1
    move.b      #MUSIC_TO_MEMORY_TASK, d0
    move.l      #TILE_MOVE, d1
    trap        #15
    rts
InitLosingSound:
    lea         GameOverNoise, a1
    move.b      #MUSIC_TO_MEMORY_TASK, d0
    move.l      #GAME_OVER, d1
    trap        #15
    rts
InitWinningSound:
    lea         SuccessNoise, a1
    move.b      #MUSIC_TO_MEMORY_TASK, d0
    move.l      #SUCCESS_WIN, d1
    trap        #15
    rts
**************************************************
playTitleSound:
    move.b      #PLAY_MUSIC_TASK, d0
    move.l      #TITLE_SCREEN_MUSIC, d1
    move.l      #PLAY_MUSIC_ONCE, d2
    trap        #15       
    rts
    
PlayTileMoveNoise:
     move.b      #PLAY_MUSIC_TASK, d0
     move.l      #TILE_MOVE, d1
     move.l      #PLAY_MUSIC_ONCE, d2
     trap        #15
     rts
PlayLosingNoise:
     move.b      #PLAY_MUSIC_TASK, d0
     move.l      #GAME_OVER, d1
     move.l      #PLAY_MUSIC_ONCE, d2
     trap        #15
     rts 
     
PlayWinningNoise:
     move.b      #PLAY_MUSIC_TASK, d0
     move.l      #SUCCESS_WIN, d1
     move.l      #PLAY_MUSIC_ONCE, d2
     trap        #15
     rts 
       



*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
