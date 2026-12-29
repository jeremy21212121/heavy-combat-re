' ============================================================================
'
'  HEAVY COMBAT  v1.03   -   reconstructed source
'
'  Original game and code (c) 1997 Scott Bias.  This file is a human-readable
'  reconstruction made by disassembling HC.EXE; it is NOT the original source.
'
'  Language:  MoonRock (Rowan Crowe) - a BASIC-like compiler that emits MASM/TASM
'             assembly.  Sound: DiamondWare Sound Toolkit 2.20 (DWS.LIB).
'  Build:     MRC HC /3 /E /F  ->  HC.ASM -> MASM/TASM -> LINK with DWS.LIB
'
'  -----------------------------------------------------------------------
'  HOW TO READ THIS
'  -----------------------------------------------------------------------
'  * `sub name  ' [xxxx]` gives the offset of the routine in the code segment,
'    exactly as in analysis/annotated/HC_annotated.lst (the ground truth).
'  * Lines starting with @ are the inline assembly of the original, copied
'    from the disassembly (registers and ports are real).
'  * MoonRock statements are reconstructions: `mov word[var],imm` -> `var = imm`,
'    `cmp/jne` -> `if ... then`, `loop` -> `for ... next`.  Where the original
'    could have used either a statement or asm, the asm is shown.
'  * All identifiers are descriptive names invented during the analysis - the
'    original ones are lost.  Register-only "parameters" (DS:DX, SI, DI) are
'    the calling convention of the original: the caller sets registers with
'    inline asm right before the call.
'  * "..." marks places where only the outline of the code is given; the
'    annotated listing has every instruction.
'  * Pseudo-names used for brevity:
'      keypressed      = ZF after INT 16h AH=01h
'      delay4          = MOV DL,0FFh / CALL delay, four times
'      sg_redraw (shown with save_game_screen) and its equivalents ig_redraw /
'      ig_redraw2 / mm_slide = repaint code that each menu repeats verbatim
'      In timer_tick and a few enemies, short names stand for variables that have
'      no good name yet; the address is given in a comment or in the table there.
'  * Far arrays (dim far) each occupy one 64 KB segment; their order in the EXE
'    is WORLD, SPR, SCRATCH, BACKBUF, SND1..SND4.  In the asm below a name in
'    capitals (DATA, WORLD, SPR ...) is that segment as resolved by the linker.
'
' ============================================================================

BEGIN DEF

  ' ------------------------------------------------------------------ keyboard
  %ScanEsc   = 1
  %ScanUp    = 72          ' 0x48
  %ScanLeft  = 75          ' 0x4B
  %ScanRight = 77          ' 0x4D
  %ScanDown  = 80          ' 0x50
  %ScanEnter = 28          ' 0x1C
  %ScanPause = 25          ' 0x19  "P"
  %ScanSpace = 57          ' 0x39
  %ScanBkSp  = 14          ' 0x0E

  ' ------------------------------------------------------------------ video
  %VGA      = &HA000
  %ScreenWidth  = 320
  %ScreenHeight = 200
  %ScreenBytes  = 64000        ' 0xFA00

  ' ------------------------------------------------------------------ STK calls
  ' DiamondWare Sound Toolkit - called with CALL FAR, arguments on the stack.
  '   06F4:0F90 dwsInit            06F4:0DA0 dwsdPlaySample (far ptr to a play record)
  '   06F4:1086 dwsCheckHardware   06F4:0EAC dwsdStopSample (far ptr)
  '   06F4:0518 dwsAutoDetect      0866:009C stkTimerInit   (rate 0-3; the game passes 2 = PIT/16384 = 72.8 Hz)
  '   06F4:08F4 dwsdSetVolume(word)0866:0123 stkTimerRead    -> DX:AX tick count

  ' ------------------------------------------------------------------ far arrays
  ' Each is one segment.  Sizes are the amounts the game actually uses.
  DIM FAR world@[65535]        ' WORLD  enemy sprite files (at 0x8728) + enemy state
  DIM FAR spr@[65535]          ' SPR    sol.a (player frames) at 0, hcenable.a at 0xA7F8, player state
  DIM FAR scratch@[63999]      ' SCRATCH decoded background (clean copy)
  DIM FAR backbuf@[63999]      ' BACKBUF frame being composed
  DIM FAR snd1@[65535]         ' SND1   snd.hc bank + play records at 0xE7B8..
  DIM FAR snd2@[65535]         ' SND2   three .dwd loaded at start + on-demand .dwd at 0x878C, records at 0xFCAD..
  DIM FAR snd3@[65535]         ' SND3   snd3.hc bank, records at 0x9716..
  DIM FAR snd4@[65535]         ' SND4   on-demand files at 0x1540, records at 0x3091..

  ' The near data segment (DATA) is used as one more 64 KB arena:
  DIM data@[65535]
  '   &H0000  file just loaded (hcbg5.pcx)       &H878C  hcgmenu.a (in-game menu art)
  '   &HA410  sprite buffer (gexpl1/gexpl2/num)   &HF230  filebuf: snum.hc, hca-z.a, sgame*.hc
  '   &HF816  file-name strings                  &HF978  A..Z scan codes
  '   &HF992  slot_names 4 x 23                  &HF9EE  name_buf 23
  '   &HFA05  variables                         &HFA61  letter_off 26 words
  '   &HFA95  small_digit_off 10 words          &HFAA9  digit_off 10 words
  '   &HFADB  registration buffer (2 bytes)     &HFBCC  reg_input 7 bytes   &HFBD3 "229091"

  ' ------------------------------------------------------------------ globals (DATA)
  COMMON save_slot%, name_cursor_col%, name_cursor_row_base%, cursor_colour@
  COMMON arrow_sprite_off%, arrow_pos%
  COMMON quit_flag%, pause_flag%, demo_flag%          ' demo_flag: 1 = game, 0 = demo
  COMMON menu_sel%
  COMMON anim_base%
  COMMON hit_anim_flag%, hit_anim_base%, hit_anim_pos%, hit_anim_speed%, hit_anim_speed2%, hit_anim_speed3%
  COMMON enemy_hit_flag%, enemy_hit_base%, enemy_hit_pos%, enemy_hit_speed%, enemy_hit_speed2%, enemy_hit_speed3%
  COMMON death_anim_flag%, death_anim_base%, death_anim_pos%, death_anim_speed%, death_anim_speed2%, death_anim_speed3%
  COMMON scroll_flags%, scroll_down_cnt%, scroll_h_cnt%, scroll_up_cnt%
  COMMON level%, kills%, score_anim_cnt%, score%, score_speed%
  COMMON key_ctrl@, key_alt@, demo_key@, volume@
  COMMON game_mode%                                   ' 0 play, 1 score screen, 2 roll-up, 3 game-over anim
  COMMON cursor_pos%, last_timer%, saved_bp%
  COMMON digit_x%, digit_frame%, digit_ones_x%, digit_tens_x%, digit_hund_x%
  COMMON digit_hund%, digit_tens%, digit_ones%, flash_pos%
  COMMON registered@

  ' ------------------------------------------------------------------ globals (WORLD) - enemy
  COMMON enemy_level%                                 ' 0,1 soldier  2,3 jeep  4 radio operator
  COMMON enemy_x%, enemy_row%, enemy_screen_off%, enemy_move_timer%, enemy_dir%
  COMMON enemy_active%, enemy_anim_cnt%, enemy_action%, enemy_action_busy%, enemy_think_timer%
  COMMON ea_sprite%, ea_sprite2%, ea_speed%, ea_speed2%, ea_speed3%, ea_speed4%
  COMMON kills_this_round%                            ' difficulty 3..0
  COMMON hist_idx%, radio_lives%, radio_dead%, radio_busy%, radio_timer%, radio_dir%
  COMMON jet_active%, bomb_active%, bomb_exploding%, jeep_active%, soldier_active%

  ' ------------------------------------------------------------------ globals (SPR) - player
  COMMON player_x%, player_sprite%, player_screen_off%, standing%, dead%, busy%
  COMMON current_weapon%, weapon_sprite%, weapon_ammo%, lives%
  COMMON weapon1_state%, weapon2_state%, weapon3_state%, weapon4_state%, weapon5_state%
  COMMON knife_x%, knife_timer%, demo_phase%, demo_timer%

  ' ------------------------------------------------------------------ subroutines (all parameter-less)
  SUB set_mode13h
  SUB set_text_mode
  SUB cls
  SUB locate_cursor
  SUB print_asciz                 ' DS:DX -> ASCIZ text (text mode)
  SUB putchar                     ' DL = character
  SUB clear_vga
  SUB clear_backbuffer
  SUB copy_bg_to_backbuf
  SUB show_backbuffer
  SUB wait_vretrace
  SUB vga_palette_enable
  SUB set_palette
  SUB loadfile                    ' DS:DX = name, SI = seek, DS:DI = destination (BP = size)
  SUB pcx_to_scratch
  SUB pcx_to_vga
  SUB delay                       ' DL = loops of 65535
  SUB random_bx                   ' BX = pseudo-random
  SUB read_input                  ' one STK timer tick -> timer_tick
  SUB flush_keys
  SUB scroll_v
  SUB scroll_h_small
  SUB flash_white
  SUB load_small_digits
  SUB load_alphabet
  SUB blit_letter
  SUB draw_slot_names
  SUB draw_name_cursor
  SUB set_name_row
  SUB menu_arrow_pos
  SUB highlight_menu_item
  SUB draw_menu_arrow
  SUB draw_lives_icons
  SUB draw_about_small
  SUB draw_kill_counter
  SUB draw_score
  SUB blit_hud_digit
  SUB blit_hud_small_digit
  SUB show_score_digits
  SUB roll_score_up
  SUB game_over_start
  SUB game_over_anim
  SUB new_game_init
  SUB init_player
  SUB pick_enemy_level
  SUB main_menu
  SUB in_game_menu
  SUB show_nag_screens
  SUB save_game_screen
  SUB load_game_screen
  SUB spawn_soldier
  SUB spawn_jeep
  SUB spawn_radio
  SUB enemy_choose_action
  SUB enemy_decide_move
  SUB enemy_respawn
  SUB enemy_animate
  SUB check_weapon_unlock
  SUB check_resupply
  SUB skip_locked_weapon
  SUB player_stand
  SUB player_duck
  SUB player_walk_left
  SUB player_walk_right
  SUB aim_left
  SUB aim_right
  SUB knife_left
  SUB knife_right
  SUB player_fire_weapon
  SUB player_sprite_by_pos
  SUB player_calc_offset
  SUB player_dies
  SUB player_death_anim
  SUB timer_tick
  SUB demo_enemy_walk
  ' ... plus about 120 more animation / hit / weapon routines, see the index at the end

BEGIN CODE

  ' ==========================================================================
  '  MAIN PROGRAM   [0000]
  ' ==========================================================================

  ' ---- load every asset into its segment ----------------------------------
  @mov  ax,SND1
  @mov  ds,ax
  @xor  si,si                          ' seek 0
  @mov  di,&H05DC
  @mov  dx,&HE72B                      ' "snd.hc"
  CALL loadfile

  @mov  ax,SND2
  @mov  ds,ax
  @xor  si,si
  @xor  di,di
  @mov  dx,&HFBF9                      ' "mslexp.dwd"  -> SND2:0
  CALL loadfile
  @xor  si,si
  @mov  di,&H6C98
  @mov  dx,&HFC1C                      ' "chpblade.dwd"
  CALL loadfile
  @xor  si,si
  @mov  di,&HDCB4
  @mov  dx,&HFCA1                      ' "bzkfire.dwd"
  CALL loadfile

  @mov  ax,SND3
  @mov  ds,ax
  @xor  si,si
  @xor  di,di
  @mov  dx,&H970E                      ' "snd3.hc"
  CALL loadfile

  ' saved-game names: load each slot file into filebuf, copy the 23-byte name
  FOR i% = 1 TO 4
    @mov  ax,DATA
    @mov  ds,ax
    @xor  si,si
    @mov  di,&HF230
    @mov  dx,OFFSET sgame_name[i%]     ' "sgame1.hc" .. "sgame4.hc"
    CALL loadfile
    FOR j% = 0 TO 22
      slot_names[j% + (i%-1)*23] = filebuf[j%]
    NEXT
  NEXT

  @mov  ax,DATA
  @mov  ds,ax
  @xor  si,si
  @mov  di,&HF230
  @mov  dx,&HF87C                      ' "snum.hc" (HUD digits)
  CALL loadfile
  @xor  si,si
  @xor  di,di
  @mov  dx,&HF8DB                      ' "hcbg5.pcx" (background + palette)
  CALL loadfile
  saved_bp% = bp%                      ' file size returned by loadfile

  @mov  si,2                           ' skip the 2-byte width/height header
  @mov  di,&HA410
  @mov  dx,&HF863                      ' "gexpl1.a"
  CALL loadfile
  anim_base% = 0
  @mov  di,bp                          ' second file right behind the first
  @mov  word ptr ds:[&HFA1A],di
  @mov  si,2
  @add  di,&HA410
  @mov  dx,&HF86C                      ' "gexpl2.a"
  CALL loadfile

  @mov  ax,WORLD
  @mov  ds,ax
  @xor  si,si
  @xor  di,di
  @mov  dx,&HF488                      ' "enm.a"
  CALL loadfile

  @mov  ax,SPR
  @mov  ds,ax
  @xor  si,si
  @xor  di,di
  @mov  dx,&HAD0C                      ' "sol.a" (player)
  CALL loadfile
  @xor  si,si
  @mov  di,&HA7F8
  @mov  dx,&HAD12                      ' "hcenable.a" (weapon banners)
  CALL loadfile

  ' ---- DiamondWare Sound Toolkit -------------------------------------------
  @mov  ax,SND1
  @mov  ds,ax
  @push ds
  @push &HE748                         ' hardware-description structure
  @push ds
  @push &HE758
  CALL FAR dwsCheckHardware            ' 06F4:1086
  @push ds
  @push &HE758
  @push ds
  @push &HE798
  CALL FAR dwsAutoDetect               ' 06F4:0518
  @mov  ax,190
  @push ax
  CALL FAR dwsdSetVolume               ' 06F4:08F4
  @mov  ax,2
  @push ax
  CALL FAR stkTimerInit                ' 0866:009C   PIT reprogrammed to 72.8 ticks/s (4 x the DOS rate)

  ' ---- registration [0172] --------------------------------------------------
  @mov  ax,DATA
  @mov  ds,ax
  @xor  si,si
  @mov  dx,&HFAD1                      ' "hcreg.ame"
  @mov  di,&HFADB                      ' reg_buffer
  CALL loadfile
  registered@ = 0
  IF reg_buffer[1] = 1 THEN
    registered@ = 1
    GOTO main_loop
  ENDIF

reg_again:
  CALL set_text_mode
  CALL cls
  cursor_pos% = &H0003 : CALL locate_cursor
  @mov  dx,OFFSET reg_msg1             ' "        please enter your registration number"
  CALL print_asciz
  cursor_pos% = &H0203 : CALL locate_cursor
  @mov  dx,OFFSET reg_msg2             ' "        now or press the ESC key to bypass registration "
  CALL print_asciz
  @mov  bx,0
  cursor_pos% = &H023B
reg_key:
  @xor  ah,ah
  @int  &H16                           ' wait for a key
  IF ah = %ScanEsc THEN GOTO main_loop            ' bypass
  IF al = 8 THEN                                   ' Backspace
    IF bx <> 0 THEN
      @mov  dl,0
      reg_input[bx] = 0
      CALL putchar
      IF bx = 0 THEN
        cursor_pos% = &H023B
      ELSE
        cursor_pos% = cursor_pos% - &H100        ' one column left
      ENDIF
      CALL locate_cursor
      bx = bx - 1
    ENDIF
    GOTO reg_key
  ENDIF
  IF al = 13 THEN                                  ' Enter: compare with the code
    @mov  si,0
    @mov  di,0
    FOR k% = 0 TO 6
      IF reg_input[k%] <> reg_code[k%] THEN GOTO reg_wrong      ' "229091" at 0xFBD3
    NEXT
    @mov  ax,DATA
    @mov  ds,ax
    @mov  dx,&HFAD1                      ' create "hcreg.ame"
    @xor  cx,cx
    @mov  ah,&H3C
    @int  &H21
    @xchg bx,ax
    @mov  cx,2                           ' write 2 bytes from reg_buffer+2 (01 01)
    @mov  dx,&HFADD
    @mov  ah,&H40
    @int  &H21
    @mov  ah,&H3E
    @int  &H21                           ' close
    registered@ = 1
    CALL set_text_mode
    CALL cls
    cursor_pos% = 2 : CALL locate_cursor
    @mov  dx,OFFSET reg_msg3             ' " Thanks for registering !!!"
    CALL print_asciz
    @xor  ah,ah
    @int  &H16
    GOTO main_loop
  ENDIF
  IF bx < 6 THEN                                  ' ordinary character
    @mov  dl,al
    CALL putchar
    reg_input[bx] = al
    bx = bx + 1
    cursor_pos% = cursor_pos% + &H100
  ENDIF
  GOTO reg_key

reg_wrong:
  CALL set_text_mode
  CALL cls
  cursor_pos% = 2 : CALL locate_cursor
  @mov  dx,OFFSET reg_msg4             ' " Sorry, that is an incorect registration number!"
  CALL print_asciz
  cursor_pos% = &H0202 : CALL locate_cursor
  @mov  dx,OFFSET reg_msg5             ' " If you dont have a registration # press the ESC key  "
  CALL print_asciz
  @xor  ah,ah
  @int  &H16
  IF ah = %ScanEsc THEN GOTO main_loop
  GOTO reg_again

  ' ==========================================================================
  '  MAIN LOOP   [02C3]
  ' ==========================================================================
main_loop:
  CALL set_mode13h
  CALL set_palette
  demo_flag% = 1                        ' 1 = player's game, 0 = demo
  CALL main_menu                        ' returns with menu_sel / quit_flag / demo_flag
  IF quit_flag% <> 0 THEN GOTO exit_program
  CALL new_game_init
  IF demo_flag% = 0 THEN
    CALL pick_enemy_level
    lives% = 6
  ENDIF
  @mov  ax,DATA
  @mov  ds,ax
  @xor  si,si
  @xor  di,di
  @mov  dx,&HF8DB                      ' "hcbg5.pcx"
  CALL loadfile
  CALL pcx_to_scratch
  CALL init_player

game_loop:
  IF game_mode% = 0 THEN GOTO play_input

  ' ---- playing: read_input runs one timer_tick whenever the STK counter moves
  CALL read_input
  IF game_mode% = 3 THEN GOTO game_loop              ' game-over animation runs on ticks only
  CALL flush_keys
  CALL read_input
  @mov  ah,1
  @int  &H16
  IF NOT keypressed THEN GOTO wait_key
  GOTO have_key

wait_key:
  IF game_mode% = 1 THEN CALL delay4                  ' slow polling on the score screen
  @xor  ah,ah
  @int  &H16                                          ' block for a key
  IF registered@ = 0 THEN CALL show_nag_screens
  CALL flush_keys
  @xor  ah,ah
  @int  &H16
  GOTO main_loop                                      ' any key -> menu

have_key:
  @xor  ah,ah
  @int  &H16
  CALL copy_bg_to_backbuf
  CALL show_score_digits
  score_anim_cnt% = level%
  scroll_flags% = 0
  CALL update_hit_flash
  CALL show_backbuffer
  CALL delay4
  CALL flush_keys
  @xor  ah,ah
  @int  &H16
  IF registered@ = 0 THEN CALL show_nag_screens
  CALL flush_keys
  @xor  ah,ah
  @int  &H16
  GOTO main_loop

play_input:
  IF demo_flag% <> 0 THEN GOTO player_input           ' 0 = demo: only ESC is honoured
  @mov  ah,1
  @int  &H16
  IF keypressed THEN
    @xor  ah,ah
    @int  &H16
    IF ah = %ScanEsc THEN
      IF registered@ = 0 THEN CALL show_nag_screens
      CALL flush_keys
      @xor  ah,ah
      @int  &H16
      GOTO main_loop
    ENDIF
  ENDIF
  GOTO act_on_key

player_input:
  IF (scroll_flags% AND 3) = 0 THEN                   ' modifier keys from the BIOS
    @mov  ax,&H40
    @mov  es,ax
    @mov  al,byte ptr es:[&H17]                       ' BIOS shift flags
    @mov  ah,al
    @and  al,4
    @mov  byte ptr ds:[key_ctrl@],al                   ' bit 2 = CTRL
    @and  ah,8
    @mov  byte ptr ds:[key_alt@],ah                    ' bit 3 = ALT
    @pop  es
  ENDIF
  @mov  ah,1
  @int  &H16
  IF keypressed THEN GOTO read_key
  demo_key@ = 0
  GOTO act_on_key

read_key:
  @xor  ah,ah
  @int  &H16
  IF ah = %ScanEsc THEN
    CALL in_game_menu                                 ' EXIT / HELP / LOAD / SAVE
    IF ax = 1 THEN GOTO main_loop                     ' "EXIT" was chosen
    GOTO act_on_key
  ENDIF
  IF ah = %ScanPause THEN                             ' "P"
    pause_flag% = 1
    GOTO pause
  ENDIF
  IF ah = %ScanUp OR ah = %ScanLeft OR ah = %ScanRight OR ah = %ScanDown THEN
    demo_key@ = ah                                    ' the key the frame acts on
  ENDIF

act_on_key:                                           ' [0482]
  IF standing% = 1 THEN GOTO standing_keys
  IF dead% <> 0 THEN GOTO after_keys
  IF demo_key@ = %ScanUp THEN
    CALL player_stand
    knife_x% = player_x% + 30
    GOTO after_keys
  ENDIF
  IF demo_key@ = %ScanLeft THEN CALL player_walk_left : GOTO after_keys
  IF demo_key@ = %ScanRight THEN CALL player_walk_right
  GOTO after_keys

standing_keys:
  IF demo_key@ = %ScanDown THEN CALL player_duck : GOTO after_keys
  IF demo_key@ = %ScanLeft THEN
    IF current_weapon% = 0 THEN
      CALL knife_left
    ELSEIF current_weapon% = 1 THEN
      CALL aim_left
    ENDIF
    GOTO after_keys
  ENDIF
  IF demo_key@ = %ScanRight THEN
    IF current_weapon% = 0 THEN
      CALL knife_right
    ELSEIF current_weapon% = 1 THEN
      CALL aim_right
    ENDIF
  ENDIF

after_keys:
  CALL read_input                                     ' world update + render (if a tick passed)
  IF pause_flag% <> 0 THEN
pause:
    CALL wait_vretrace
    CALL draw_about_small                             ' "PAUSE - PRESS ANY KEY" (hcpause.a)
    @xor  ah,ah
    @int  &H16
    pause_flag% = 0
  ENDIF
  GOTO game_loop

exit_program:
  CALL FAR dwsInit                                    ' 06F4:0F90
  CALL FAR &H0866:&H0067                              ' STK timer stop
  CALL FAR &H06F4:&H074A                              ' STK shutdown
  CALL set_text_mode
  CALL cls
  @mov  ax,&H4C00
  @int  &H21                                          ' terminate (errorlevel 0)

  ' ---- unreferenced leftovers kept from development ------------------------
  ' [055A] play the sample at SND1:E7A8 (never called; probably kept for testing)
  ' [056F] create "hcenable.a" and write 0x50D bytes from SPR:A7F8: the save routine
  '        for one of the game's own sprite files.  Most likely the remains of the author's
  '        sprite-building tool (inferred): the .A files were probably produced with the
  '        game's own buffers.


' ============================================================================
'  LOW-LEVEL HELPERS  (all inline assembly in the original)
' ============================================================================

SUB set_mode13h  ' [6489]
  @mov ah,0
  @mov al,&H13
  @int &H10
END SUB

SUB set_text_mode  ' [64C8]  BIOS mode 2 = 80x25 colour text
  @mov ax,2
  @int &H10
END SUB

SUB cls  ' [64D0]  BIOS: scroll the whole window up, attribute 7
  @xor ax,ax
  @xor cx,cx
  @mov dh,&H18
  @mov dl,&H4F
  @mov bh,7
  @mov ah,6
  @int &H10
END SUB

SUB locate_cursor  ' [640D]  cursor_pos% = row * 256 + column
  @mov ax,DATA
  @mov ds,ax
  @mov dx,word ptr ds:[cursor_pos%]
  @mov ah,2
  @mov bh,0
  @int &H10
END SUB

SUB putchar  ' [643E]  DL = character
  @mov ah,2
  @int &H21
END SUB

SUB print_asciz  ' [6425]  DS:DX -> zero-terminated text (text mode only)
  @pushf
  @cld
  @mov si,dx
pa_next:
  @lodsb
  @or al,al
  @je pa_done
  @mov dl,al
  CALL putchar
  @jmp pa_next
pa_done:
  @popf
END SUB

SUB clear_vga  ' [6492]  64000 zero words -> A000
  @mov ax,&HA000
  @mov es,ax
  @xor di,di
  @xor ax,ax
cv_loop:
  @mov word ptr es:[di],ax
  @inc di
  @inc di
  @cmp di,&HFA00
  @jbe cv_loop
END SUB

SUB clear_backbuffer  ' [64AD]  same loop with ES = BACKBUF
  @mov ax,BACKBUF
  @mov es,ax
  @xor di,di
  @xor ax,ax
cb_loop:
  @mov word ptr es:[di],ax
  @inc di
  @inc di
  @cmp di,&HFA00
  @jbe cb_loop
END SUB

SUB copy_bg_to_backbuf  ' [6467]  start a clean frame: SCRATCH -> BACKBUF
  @mov ax,BACKBUF
  @mov es,ax
  @mov ax,SCRATCH
  @mov ds,ax
  @mov cx,&H3E80            ' 16000 dwords = 64000 bytes (80386 instruction: compiler switch /3)
  @xor si,si
  @xor di,di
  @cld
  @rep movsd
END SUB

SUB show_backbuffer  ' [6445]  BACKBUF -> VGA
  @mov ax,&HA000
  @mov es,ax
  @mov ax,BACKBUF
  @mov ds,ax
  @mov cx,&H3E80
  @xor si,si
  @xor di,di
  @cld
  @rep movsd
END SUB

SUB wait_vretrace  ' [660C]  poll VGA input status 1 (port 3DAh) bit 3
  @mov dx,&H3DA
vr_wait_end:
  @in al,dx
  @test al,8
  @jne vr_wait_end         ' while in retrace
vr_wait_start:
  @in al,dx
  @test al,8
  @je vr_wait_start        ' until retrace begins
END SUB

SUB vga_palette_enable  ' [656F]
  @mov al,&HFF
  @mov dx,&H3C6            ' DAC pixel mask
  @out dx,al
END SUB

SUB set_palette  ' [651F]  256 entries from the last 768 bytes of hcbg5.pcx (DATA:0)
  @mov ax,DATA
  @mov ds,ax
  @mov si,word ptr ds:[saved_bp%]
  @sub si,&H300            ' saved_bp% = size of the last file loaded
  @xor ax,ax
  @mov bx,&H100            ' 256 entries
  CALL vga_palette_enable
  @mov al,0
  @mov dx,&H3C8            ' palette write index
  @out dx,al
  @mov dx,&H3C9            ' palette data
pal_next:
  @mov al,byte ptr [si]    ' R
  @shr al,1
  @shr al,1                ' PCX stores 0..255 here; the DAC wants 0..63
  @out dx,al
  @inc si
  @mov al,byte ptr [si]    ' G
  @shr al,1
  @shr al,1
  @out dx,al
  @inc si
  @mov al,byte ptr [si]    ' B
  @shr al,1
  @shr al,1
  @out dx,al
  @inc si
  @dec bx
  @cmp bx,0
  @jne pal_next
END SUB

SUB loadfile  ' [64E7]
  ' DS:DX = ASCIZ file name, SI = file offset to start at, DS:DI = destination.
  ' Returns the file size in BP.  Errors are never checked (a missing file just
  ' leaves the buffer as it was).
  @mov ax,&H3D00           ' open existing file, read-only
  @int &H21
  @push ax
  @mov bx,ax               ' handle
  @xor cx,cx
  @xor dx,dx
  @mov ax,&H4202           ' seek to end -> DX:AX = size
  @int &H21
  @mov bp,ax
  @xor cx,cx
  @mov dx,si
  @mov ax,&H4200           ' seek to SI (2 = skip the sprite header)
  @int &H21
  @mov dx,di
  @mov cx,bp               ' read "size" bytes (fewer if we started at SI)
  @mov ah,&H3F
  @int &H21
  @pop ax
  @xchg bx,ax              ' handle back into BX
  @mov ax,&H3E00           ' close
  @int &H21
END SUB

SUB pcx_to_scratch  ' [657A]  decode the PCX at DATA:0 into SCRATCH
  @mov ax,DATA
  @mov ds,ax
  @mov ax,SCRATCH
  @mov es,ax
  @mov si,&H80             ' 128-byte PCX header
  @xor di,di
pcx_next:
  @mov al,byte ptr [si]
  @cmp al,&HBF
  @jbe pcx_literal         ' 0..0xBF : one literal pixel
  @sbb al,&HC0             ' 0xC0..0xFF : run length = byte - 0xC0
  @mov ah,0
  @mov cx,ax
  @inc si
pcx_run:
  @mov al,byte ptr [si]
  @mov byte ptr es:[di],al
  @inc di
  @loop pcx_run
  @inc si
  @cmp di,&HFA00
  @jae pcx_done
  @jmp pcx_next
pcx_literal:
  @mov byte ptr es:[di],al
  @inc si
  @inc di
  @cmp di,&HFA00
  @jb pcx_next
pcx_done:
END SUB

SUB pcx_to_vga  ' [65C3]  identical, ES = A000 (menus and slides)
END SUB

SUB delay  ' [663C]  DL = number of 65535-iteration loops.  CPU-speed dependent!
  @mov ax,&HFFFF
dl_loop:
  @nop
  @dec ax
  @cmp ax,0
  @jne dl_loop
  @dec dl
  @cmp dl,0
  @jne dl_loop
END SUB

SUB random_bx  ' [6654]  BX = DOS time + VGA status port + an enemy variable
  @mov ah,&H2C             ' get time: CX = hours:minutes, DX = seconds:hundredths
  @int &H21
  @add cx,dx
  @mov dx,&H3DA
  @in ax,dx                ' bits change with the retrace - a few "random" bits
  @add ax,cx
  @mov bx,ax
  @mov ax,WORLD
  @mov ds,ax
  @add bx,word ptr ds:[enemy_screen_off%]
END SUB

SUB read_input  ' [661E]  poll the 72.8 Hz tick counter; at most ONE tick handled per call
  @mov ax,DATA
  @mov ds,ax
  CALL FAR stkTimerRead   ' 0866:0123 -> DX:AX = 32-bit tick count
  @cmp ax,word ptr ds:[last_timer%]
  @je ri_done             ' no new tick
  @mov word ptr ds:[last_timer%],ax
  ' Ticks that arrived while the game was busy drawing are skipped here
  ' (last_timer jumps to the current value), so below 72.8 updates/s the
  ' game speed is the speed of one timer_tick = CPU-speed dependent.
  CALL timer_tick
ri_done:
END SUB

SUB flush_keys  ' [16C4]
flush_loop:
  @mov ah,1
  @int &H16
  @je flush_done
  @mov ah,0
  @int &H16
  @jmp flush_loop
flush_done:
END SUB

SUB scroll_v  ' [6674]  vertical scroll of the VGA by two scanlines, on phases 0 and 4 of every 8 ticks
  @mov ax,&HA000
  @mov es,ax
  @mov ax,DATA
  @mov ds,ax
  @mov ax,word ptr ds:[scroll_flags%]
  @and ax,7
  @cmp ax,0
  @je sv_up
  @cmp ax,4
  @je sv_down
  @jmp sv_done
sv_up:                     ' everything below row 2 moves up (0xE22C byte copies)
  @mov si,&H280
  @xor di,di
  @mov cx,&HE22C
sv_up_loop:
  @mov al,byte ptr es:[si]
  @mov byte ptr es:[di],al
  @inc si
  @inc di
  @loop sv_up_loop
  @jmp sv_done
sv_down:                   ' backwards copy two rows down
  @mov si,&HE22C
  @mov di,&HE4AC
  @mov cx,&HE22C
sv_down_loop:
  @mov al,byte ptr es:[si]
  @mov byte ptr es:[di],al
  @dec si
  @dec di
  @loop sv_down_loop
sv_done:
END SUB

SUB scroll_h_small  ' [6716]  same idea horizontally: 320 bytes, phases 0 and 8 of every 16
  ' ... identical structure with 0x140 instead of 0x280 (see listing)
END SUB

SUB scroll_h  ' [66C5]  full horizontal scroll - present in the EXE but never called
END SUB

SUB flash_white  ' [6767]  fill the back buffer with colour 15 (hit flash)
  @mov ax,BACKBUF
  @mov es,ax
  @mov di,0
  @mov cx,&H7D00           ' 32000 words = 64000 bytes
  @mov ah,&HF
  @mov al,&HF
fw_loop:
  @mov word ptr es:[di],ax
  @add di,2
  @loop fw_loop
END SUB

' ============================================================================
'  THE SPRITE BLITTER  (the heart of the graphics code)
' ============================================================================
' The same RLE decoder was pasted once per sprite size.  Parameters:
'
'   routine          source                          size      destination
'   blit_letter      alphabet  (DATA:0xF230 + DX)    50 x 10   VGA      (save names)
'   blit50_to_vga    SPR:[si]                        50 x 10   VGA
'   sub_3B3C         SPR:[si]                        50 x 10   BACKBUF  (weapon icon, HUD)
'   blit_hud_digit   sprite_buffer (num.hc)          50 x 20   BACKBUF  (score digits)
'   blit_hud_small_digit  filebuf (snum.hc)          50 x 33   BACKBUF  (HUD digits)
'   blit50_to_backbuf, blit50_to_backbuf2, blit_enemy50,
'   blit_projectile50, blit_gunner, draw_menu_arrow  50 x 33   BACKBUF / VGA
'   blit_60_to_backbuf                               60 x 33   BACKBUF  (player while walking)
'   blit85_to_backbuf    hcenable.a                  85 x 33   BACKBUF  ("... ENABLED" banners)
'   blit50_cliprows, blit_enemy_radio                50 x 40   BACKBUF  (row-clipped)
'   blit_soldier, blit_radio, blit_player, blit_player_clipped,
'   blit_radio_clip, radio_call_anim, SB4ESCRN        90 x 60   BACKBUF / SCRATCH
'   draw_about_small   hcpause.a                    150 x 30   VGA
'   blit150_to_backbuf, blit_jeep_clipped, blit_jeep_part,
'   draw_about_art, draw_gamemenu_bg, draw_slots_bg 150 x 100   BACKBUF / VGA
'
' Sprite format:  00..FD = literal pixel, FF = transparent pixel,
'                 FE cnt val = cnt pixels of val (val FF = cnt transparent).
' A frame ends when width*height pixels have been produced; the rest of a run
' crossing the boundary is discarded.

SUB rle_blit_template  ' [48B5] blit_player shown; DS:SI = sprite, ES:DI = screen offset
  @xor cx,cx
  @mov bp,5400             ' pixels in a frame  (width * height)
  @mov dl,90               ' pixels per row
rb_next:
  @mov al,byte ptr [si]
  @inc si
  @cmp al,&HFE
  @jne rb_not_run
  @mov cl,byte ptr [si]    ' run count
  @inc si
  @mov al,byte ptr [si]    ' run value
  @inc si
  @cmp al,&HFF
  @jne rb_run
rb_trans:                  ' run of transparent pixels
  @inc di
  @dec bp
  @dec dl
  @cmp dl,0
  @jne rb_trans_end
  @mov dl,90               ' row finished:
  @add di,&HE6             '   skip to the same column in the next row (320 - 90)
rb_trans_end:
  @cmp bp,0
  @je rb_done
  @loop rb_trans
  @jmp rb_next
rb_not_run:
  @cmp al,&HFF
  @je rb_one_trans         ' single transparent pixel
  @mov byte ptr es:[di],al ' literal pixel
rb_one_trans:
  @inc di
  @dec bp
  @dec dl
  @cmp dl,0
  @jne rb_lit_end
  @mov dl,90
  @add di,&HE6
rb_lit_end:
  @cmp bp,0
  @jne rb_next
  @jmp rb_done
rb_run:                    ' run of "count" pixels of value AL
  @mov byte ptr es:[di],al
  @inc di
  @dec bp
  @dec dl
  @cmp dl,0
  @jne rb_run_end
  @mov dl,90
  @add di,&HE6
rb_run_end:
  @cmp bp,0
  @je rb_done
  @loop rb_run
  @jmp rb_next
rb_done:
END SUB

SUB blit_letter  ' [07D2]  DX = glyph offset in the alphabet, DI = VGA offset
  @mov ax,DATA
  @mov ds,ax
  @mov ax,&HA000
  @mov es,ax
  @mov si,dx
  ' ... then the loop above with BP = 500, DL = 50, stride 0x10E; the source
  '     operand is [si-0xDD0], i.e. filebuf[si] with the base 0xF230 folded in.
END SUB

' ============================================================================
'  MENUS, TEXT AND THE SAVE-SLOT SCREENS
' ============================================================================

SUB load_small_digits  ' [072C]  snum.hc -> filebuf (digit_off1 points into it)
  @mov ax,DATA
  @mov ds,ax
  @xor si,si
  @mov di,&HF230
  @mov dx,&HF87C                      ' "snum.hc"
  CALL loadfile
END SUB

SUB load_alphabet  ' [074B]  hca-z.a -> filebuf (letter_off points into it)
  @mov ax,DATA
  @mov ds,ax
  @xor si,si
  @mov di,&HF230
  @mov dx,&HF8C0                      ' "hca-z.a"
  CALL loadfile
END SUB

SUB draw_slot_names  ' [085F]  the four slot names, 23 cells of 6 pixels each
  @mov ax,DATA
  @mov ds,ax
  @mov ax,&HA000
  @mov es,ax
  @mov di,&H61DB                      ' VGA offset of the first name
  k% = 0                              ' runs over all 4 x 23 name bytes (SI)
  FOR slot% = 0 TO 3
    FOR i% = 1 TO 23
      c% = slot_names[k%]
      k% = k% + 1
      IF c% <> 0 THEN                 ' 0 = space
        @mov bp,0                     ' the compiler indexes letter_off[c%-1]
        @mov al,c%                    ' with an add-loop (BP = 2 * index)
        @dec al
lookup:
        @mov dx,word ptr ds:[letter_off[bp]]
        @cmp al,0
        @je found
        @add bp,2
        @dec al
        @jmp lookup
found:
        CALL blit_letter              ' DX = glyph, DI = screen position
      ENDIF
      di% = di% + 6                   ' (ADD DI,6 in the original)
    NEXT
    di% = &H61DB + (slot% + 1) * &H1540   ' next slot: 17 scanlines further down
  NEXT
END SUB

SUB set_name_row  ' [07B2]  BX = slot -> base of the cursor row
  @mov ax,DATA
  @mov ds,ax
  name_cursor_row_base% = &H6A9C
  FOR i% = 1 TO bx%
    name_cursor_row_base% = name_cursor_row_base% + &H1540
  NEXT
END SUB

SUB draw_name_cursor  ' [076C]  blinking 5-pixel bar under the character being edited
  @mov ax,DATA
  @mov ds,ax
  @mov ax,&HA000
  @mov es,ax
  @mov si,word ptr ds:[name_cursor_row_base%]
  FOR i% = 1 TO 6                     ' 6 pixels per character cell
    @add si,word ptr ds:[name_cursor_col%]
  NEXT
  @mov cx,5
  @mov al,byte ptr ds:[cursor_colour@]
dc_loop:
  @mov byte ptr es:[si],al
  @inc si
  @loop dc_loop
  IF cursor_colour@ = &HF THEN
    cursor_colour@ = &HAF             ' alternates white / gold
  ELSE
    cursor_colour@ = &HF
  ENDIF
END SUB

SUB menu_arrow_pos  ' [0597]  BX = menu item 0..n -> arrow_pos% (0x4137 + n * 0x1E00)
  @mov ax,DATA
  @mov ds,ax
  arrow_pos% = &H4137
  FOR i% = 1 TO bx%
    arrow_pos% = arrow_pos% + &H1E00  ' 15 scanlines per item
  NEXT
END SUB

SUB draw_menu_arrow  ' [1508]  hcarrow.a (50x33) at arrow_pos%, straight to VGA
  @mov ax,DATA
  @mov ds,ax
  @mov ax,&HA000
  @mov es,ax
  @mov si,word ptr ds:[arrow_sprite_off%]
  @mov di,word ptr ds:[arrow_pos%]
  ' ... RLE blit, 50 x 33, from sprite_buffer[si] (hcarrow.a sits behind hcgmenu.a)
END SUB

SUB highlight_menu_item  ' [1ABB]  recolour the selected title-menu entry: colour 0xAA -> 0x0F
  @mov ax,DATA
  @mov ds,ax
  @mov ax,&HA000
  @mov es,ax
  SELECT CASE menu_sel%                 ' DI = top-left pixel of the entry
    CASE 0 : di% = &H6ABF              ' NEW GAME
    CASE 1 : di% = &H813F              ' HELP
    CASE 2 : di% = &H97BF              ' SOUND
    CASE 3 : di% = &HAE3F              ' DEMO
    CASE 4 : di% = &HC49A              ' ABOUT THE GAME
    CASE 5 : di% = &HDB3F              ' EXIT TO DOS
  END SELECT
  @mov ah,&HF
  @mov cx,10                           ' 10 rows ...
  FOR r% = 1 TO 10
    FOR c% = 1 TO &H82                 ' ... of 130 pixels
      @mov al,byte ptr es:[di]
      IF al = &HAA THEN @mov byte ptr es:[di],ah
      @inc di
    NEXT
    @add di,&HBE                       ' next row: 320 - 130
  NEXT
END SUB

SUB draw_lives_icons  ' [3E32]  one helmet (50x12) per life, 14 pixels apart
  @mov ax,SPR
  @mov ds,ax
  IF lives% = 0 THEN GOTO li_done
  @mov bx,0
  n% = lives%
li_next:
  @mov ax,BACKBUF
  @mov es,ax
  di% = &HE958 + bx%
  @mov si,word ptr ds:[&HAD78]          ' helmet frame offset inside sol.a
  ' ... RLE blit, 50 x 12, stride 0x10E, source SPR:[si]
  n% = n% - 1
  IF n% = 0 THEN GOTO li_done
  bx% = bx% + 14
  GOTO li_next
li_done:
END SUB

SUB draw_about_small  ' [1628]  hcpause.a ("PAUSE - PRESS ANY KEY"), 150 x 30 at 0x48D6
  @mov ax,SND4
  @mov ds,ax
  @mov si,2                            ' skip the header
  @mov di,&H1540
  @mov dx,&H3070                       ' "hcpause.a" -> SND4:0x1540
  CALL loadfile
  @mov ax,&HA000
  @mov es,ax
  @mov si,0
  @mov di,&H48D6
  ' ... RLE blit, 150 x 30, stride 0xAA, source SND4:0x1540
END SUB

SUB draw_kill_counter  ' [3C82]  "ENEMY KILLED nnn" - digits by repeated subtraction
  @mov ax,DATA
  @mov ds,ax
  v% = kills%
  d% = 0
  WHILE v% >= 100
    v% = v% - 100
    d% = d% + 2                       ' index into small_digit_off (words)
  WEND
  @mov si,word ptr ds:[small_digit_off[di]]
  @mov di,&HEF27 - &H140              ' one row above the HUD strip
  CALL blit_hud_small_digit
  d% = 0
  WHILE v% >= 10
    v% = v% - 10
    d% = d% + 2
  WEND
  @mov si,word ptr ds:[small_digit_off[di]]
  @mov di,&HEF2D - &H140
  CALL blit_hud_small_digit
  d% = 0
  WHILE v% >= 1
    v% = v% - 1
    d% = d% + 2
  WEND
  @mov si,word ptr ds:[small_digit_off[di]]
  @mov di,&HEF33 - &H140
  CALL blit_hud_small_digit
END SUB

SUB draw_score  ' [3CF6]  "SCORE nnnnn" - same technique with 10000/1000/100/10/1
  ' ... five blit_hud_small_digit calls at 0xEF5A, 0xEF60, 0xEF66, 0xEF6C, 0xEF72 (-0x140)
END SUB

SUB blit_hud_digit  ' [1D8D]  one 50x20 digit of num.hc (digit_frame -> digit_x), BACKBUF
  @mov ax,DATA
  @mov ds,ax
  @mov si,word ptr ds:[digit_frame%]
  @mov di,word ptr ds:[digit_x%]
  @mov ax,BACKBUF
  @mov es,ax
  ' ... RLE blit, 50 x 20, source sprite_buffer[si]
END SUB

SUB blit_hud_small_digit  ' [3DA9]  one 50x33 digit of snum.hc: SI = frame, DI = position
  @mov ax,DATA
  @mov ds,ax
  @mov ax,BACKBUF
  @mov es,ax
  ' ... RLE blit, 50 x 33, source filebuf[si]
END SUB

SUB show_score_digits  ' [1E20]  hundreds/tens/ones of level% by repeated subtraction
  v% = level%
  digit_hund% = 0
  WHILE v% >= 100
    v% = v% - 100
    digit_hund% = digit_hund% + 1
  WEND
  digit_tens% = 0
  WHILE v% >= 10
    v% = v% - 10
    digit_tens% = digit_tens% + 1
  WEND
  digit_ones% = v%
  ' ... then blit each digit with digit_off and blit_hud_digit
END SUB

SUB roll_score_up  ' [1F23]  game_mode 2: count the score up 100 per kill, with beeps
  @mov ax,DATA
  @mov ds,ax
  IF kills% = 0 THEN
    game_mode% = 1                      ' done -> score screen
    CALL show_score_digits
    GOTO rs_done
  ENDIF
  IF level% <> 0 AND kills% = 0 THEN CALL snd_gover2
  ' draw the current digits (hundreds only once >= 100, tens once >= 10)
  IF score_anim_cnt% >= 100 THEN
    @mov si,word ptr ds:[digit_ones%]
    IF si <> 0 THEN @shl si,1
    @mov ax,word ptr ds:[digit_off[si]]
    digit_x% = digit_hund_x% : digit_frame% = ax
    CALL blit_hud_digit
  ENDIF
  ' ... same for tens (>= 10) and ones
  IF score_speed% <> 0 THEN
    score_speed% = score_speed% - 1
    GOTO rs_done
  ENDIF
  score_speed% = 7                      ' one step every 8 ticks
  CALL snd_gover2
  IF score_anim_cnt% >= 100 THEN
    digit_ones% = digit_ones% + 1       ' carry through tens and hundreds
    IF digit_ones% = 10 THEN
      digit_ones% = 0
      digit_tens% = digit_tens% + 1
      IF digit_tens% = 10 THEN
        digit_tens% = 0
        digit_hund% = digit_hund% + 1
        IF digit_hund% = 10 THEN digit_hund% = 9
      ENDIF
    ENDIF
  ELSE
    IF score_anim_cnt% >= 10 THEN
      digit_tens% = digit_tens% + 1
      IF digit_tens% = 10 THEN digit_tens% = 0
    ENDIF
    digit_hund% = digit_hund% + 1
    IF digit_hund% = 10 THEN digit_hund% = 1
  ENDIF
  score_anim_cnt% = score_anim_cnt% + 1
  kills% = kills% - 1                   ' count the kills down while the score goes up
rs_done:
END SUB

' ============================================================================
'  MENUS
' ============================================================================

SUB main_menu  ' [17BF]  NEW GAME / HELP / SOUND / DEMO / ABOUT THE GAME / EXIT TO DOS
  CALL FAR dwsInit
  @mov ax,SND2
  @mov ds,ax
  @mov ax,1
  @mov word ptr ds:[&HFCF1],ax       ' parameter of the on-demand play record
  @xor si,si
  @mov di,&H878C
  @mov dx,&HFC43                      ' "hcopt.dwd" -> SND2:0x878C (the menu beep)
  CALL loadfile

mm_redraw:
  @mov ax,DATA
  @mov ds,ax
  @xor si,si
  @xor di,di
  @mov dx,&HF82C                      ' "hctitle6.pcx" -> DATA:0
  CALL loadfile
  CALL pcx_to_scratch
  CALL copy_bg_to_backbuf
  CALL wait_vretrace
  CALL show_backbuffer
  CALL highlight_menu_item

mm_key:
  @xor ah,ah
  @int &H16                           ' wait for a key
  IF ah = %ScanUp THEN
    CALL snd_menu_beep
    IF menu_sel% = 0 THEN menu_sel% = 6
    menu_sel% = menu_sel% - 1
    CALL pcx_to_scratch
    CALL copy_bg_to_backbuf
    CALL show_backbuffer
    CALL highlight_menu_item
    GOTO mm_key
  ENDIF
  IF ah = %ScanDown THEN
    CALL snd_menu_beep
    menu_sel% = menu_sel% + 1
    IF menu_sel% >= 6 THEN menu_sel% = 0
    CALL pcx_to_scratch
    CALL copy_bg_to_backbuf
    CALL show_backbuffer
    CALL highlight_menu_item
    GOTO mm_key
  ENDIF
  IF ah <> %ScanEnter THEN GOTO mm_key

  IF menu_sel% = 0 THEN GOTO mm_return                    ' 0 NEW GAME  -> main program
  IF menu_sel% = 1 THEN                                    ' 1 HELP: three slides
    CALL mm_slide("hcopt.pcx")                             '   how to play
    CALL mm_slide("hcopt1.pcx")                            '   keyboard commands, with the six
    ' ... weapon icons from SPR:[0xAD70..0xAD90] blitted (50x10) at 0x478A, 0x61C7, 0x7987,
    '     0x9289, 0xACC9, 0xC489 over the second slide
    CALL mm_slide("hcopt2.pcx")                            '   third slide
    GOTO mm_redraw
  ENDIF
  IF menu_sel% = 2 THEN                                    ' 2 SOUND
    @xor si,si
    @xor di,di
    @mov dx,&HF839                      ' "hcsnd.pcx"
    CALL loadfile
    CALL pcx_to_scratch
    CALL copy_bg_to_backbuf
snd_bar:                                ' every key repaints: clear, pause, show
    CALL clear_vga
    @mov dl,&HFA
    CALL delay
    CALL show_backbuffer
    CALL flush_keys
    ' the volume bar: (volume-20) segments of 5 rows, colour 0xF0+i
    @mov ch,0
    @mov cl,byte ptr ds:[volume@]
    @sub cl,&H14
    @mov ax,&HA000
    @mov es,ax
    @mov di,&H57A8
    @mov si,&HF0
    ' ... five 2-pixel steps down, then back up 0x500 and one pixel to the right, per segment
snd_key:
    @xor ah,ah
    @int &H16
    IF ah = %ScanLeft THEN
      IF volume@ >= &H17 THEN
        volume@ = volume@ - 2
        CALL set_volume
      ENDIF
      GOTO snd_bar
    ENDIF
    IF ah = %ScanRight THEN
      IF volume@ <= &HFD THEN
        volume@ = volume@ + 2
        CALL set_volume
      ENDIF
      GOTO snd_bar
    ENDIF
    IF ah = %ScanEnter THEN
      CALL set_volume
      CALL snd_hcopt_play                  ' test
      @mov dl,&HFA
      CALL delay
      CALL flush_keys
    ENDIF
    IF ah <> %ScanEsc THEN GOTO snd_key
    CALL clear_vga
    @mov dl,&HFA
    CALL delay
    CALL flush_keys
    GOTO mm_redraw
  ENDIF
  IF menu_sel% = 3 THEN                                    ' 3 DEMO
    demo_flag% = 0
    GOTO mm_return
  ENDIF
  IF menu_sel% = 4 THEN                                    ' 4 ABOUT THE GAME
    CALL clear_vga
    @mov dl,&HFA
    CALL delay
    CALL flush_keys
    @mov ax,SND4
    @mov ds,ax
    @mov si,2
    @mov di,&H1540
    @mov dx,&H3065                      ' "hcaboutg.a" -> SND4:0x1540
    CALL loadfile
    CALL clear_backbuffer
    CALL draw_about_art                 ' "Heavy Combat version 1.03 / CREATED BY SCOTT BIAS"
    CALL show_backbuffer
    @xor ah,ah
    @int &H16
    CALL clear_vga
    @mov dl,&HFA
    CALL delay
    CALL flush_keys
    GOTO mm_redraw
  ENDIF
  quit_flag% = 1                                          ' 5 EXIT TO DOS
mm_return:
END SUB

SUB set_volume  ' helper used above: dwsdSetVolume(volume)
  @mov ah,0
  @mov al,byte ptr ds:[volume@]
  @push ax
  CALL FAR dwsdSetVolume                 ' 06F4:08F4
END SUB

SUB in_game_menu  ' [05B9]  ESC during play: EXIT / HELP / LOAD GAME / SAVE GAME
  ' Returns AX = 1 when "EXIT" was chosen (back to the main menu).
  CALL FAR dwsInit
  @mov ax,SND2
  @mov ds,ax
  @mov ax,1
  @mov word ptr ds:[&HFCF1],ax
  @xor si,si
  @mov di,&H878C
  @mov dx,&HFC43                      ' "hcopt.dwd"
  CALL loadfile
  @mov ax,DATA
  @mov ds,ax
  @mov si,2
  @mov dx,&HF8AC                      ' "hcgmenu.a" -> sprite buffer (0xA410)
  @mov di,&HA410
  CALL loadfile
  @mov di,bp                          ' hcarrow.a goes right behind it
  @mov si,2
  @mov word ptr ds:[arrow_sprite_off%],di
  @add di,&HA410
  @mov dx,&HF8B6                      ' "hcarrow.a"
  CALL loadfile
  CALL wait_vretrace
  CALL show_backbuffer
  CALL draw_gamemenu_bg               ' 150x100 "EXIT HELP LOAD GAME SAVE GAME"
  arrow_pos% = &H4137
  CALL draw_menu_arrow
  sel% = 0
ig_key:
  @xor ah,ah
  @int &H16
  IF ah = %ScanEsc THEN GOTO ig_exit                      ' AX = 0: back to the game
  IF ah = %ScanUp THEN
    CALL snd_menu_beep
    IF sel% = 0 THEN sel% = 4
    sel% = sel% - 1
    CALL ig_redraw
    GOTO ig_key
  ENDIF
  IF ah = %ScanDown THEN
    CALL snd_menu_beep
    IF sel% = 3 THEN sel% = 0 ELSE sel% = sel% + 1
    CALL ig_redraw
    GOTO ig_key
  ENDIF
  IF ah <> %ScanEnter THEN GOTO ig_key
  IF sel% = 0 THEN                                        ' EXIT
    IF registered@ = 0 THEN CALL show_nag_screens
    CALL flush_keys
    @xor ah,ah
    @int &H16
    CALL clear_vga
    @mov dl,&HFA
    CALL delay
    ax% = 1
    GOTO ig_leave
  ENDIF
  IF sel% = 1 THEN                                        ' HELP = the ordering slides
    CALL order_info_slides
    CALL ig_redraw
    GOTO ig_key
  ENDIF
  IF sel% = 2 THEN                                        ' LOAD
    CALL load_game_screen
    CALL ig_redraw2
    GOTO ig_key
  ENDIF
  IF sel% = 3 THEN                                        ' SAVE
    CALL save_game_screen
    CALL ig_redraw2
    GOTO ig_key
  ENDIF
ig_exit:
  ax% = 0
ig_leave:
  @mov si,2                             ' put the explosion sprites back (the menu art overwrote them)
  @mov di,&HA410
  @mov dx,&HF863                       ' "gexpl1.a"
  CALL loadfile
  @mov di,bp
  @mov si,2
  @add di,&HA410
  @mov dx,&HF86C                       ' "gexpl2.a"
  CALL loadfile
END SUB

SUB show_nag_screens  ' [1352]  unregistered copies only
  @mov dl,&HFA
  CALL delay
  @xor si,si
  @xor di,di
  @mov dx,&HF8DB                      ' "hcbg5.pcx"
  CALL loadfile
  CALL pcx_to_scratch
  CALL copy_bg_to_backbuf
  @mov ax,SND4
  @mov ds,ax
  @mov si,2
  @mov di,&H1540
  @mov dx,&H307A                      ' "hcswmsg.a" -> SND4:0x1540
  CALL loadfile
  CALL draw_about_art                 ' "TO GET THE FULL VERSION OF HEAVY COMBAT ..." over the battlefield
  CALL show_backbuffer
  FOR i% = 1 TO 6
    @mov dl,&HFF
    CALL delay
  NEXT
  @xor ah,ah
  @int &H16
  @mov ax,DATA
  @mov ds,ax
  @xor si,si
  @xor di,di
  @mov dx,&HF8C8                      ' "pmadd.pcx"
  CALL loadfile
  CALL pcx_to_vga
  FOR i% = 1 TO 6
    @mov dl,&HC8
    CALL delay
  NEXT
  @xor ah,ah
  @int &H16
  @xor si,si
  @xor di,di
  @mov dx,&HF8D2                      ' "fgadd.pcx"
  CALL loadfile
  CALL pcx_to_vga
  FOR i% = 1 TO 6
    @mov dl,&HC8
    CALL delay
  NEXT
  @xor ah,ah
  @int &H16
END SUB

' ============================================================================
'  SAVE / LOAD
' ============================================================================

SUB save_game_screen  ' [08CA]
  @mov ax,SND1
  @mov ds,ax
  CALL load_alphabet
  CALL wait_vretrace
  CALL show_backbuffer
  @mov si,2
  @mov dx,&HE73D                      ' "hcsslots.a" -> SND1:0
  @mov di,0
  CALL loadfile
  @mov ax,DATA
  @mov ds,ax
  CALL draw_slots_bg                  ' "SAVE GAME" + four bars at VGA 0x43D6
  CALL draw_slot_names
  arrow_pos% = &H53ED
  CALL draw_menu_arrow
  slot% = 0
sg_key:
  @xor ah,ah
  @int &H16
  IF ah = %ScanEsc THEN GOTO sg_exit
  IF ah = %ScanUp THEN
    CALL snd_menu_beep
    IF slot% = 0 THEN
      slot% = 4
      arrow_pos% = &HA8ED
    ENDIF
    arrow_pos% = arrow_pos% - &H1540
    slot% = slot% - 1
    CALL sg_redraw
    GOTO sg_key
  ENDIF
  IF ah = %ScanDown THEN
    CALL snd_menu_beep
    IF slot% = 3 THEN
      arrow_pos% = &H53ED
      slot% = 0
    ELSE
      arrow_pos% = arrow_pos% + &H1540
      slot% = slot% + 1
    ENDIF
    CALL sg_redraw
    GOTO sg_key
  ENDIF
  IF ah <> %ScanEnter THEN GOTO sg_key

  ' ---- edit the name of the selected slot
  @mov ax,bx
  CALL set_name_row                   ' cursor row = 0x6A9C + slot * 0x1540
  save_slot% = bx%
  FOR i% = 0 TO 22
    name_buf[i%] = slot_names[slot% * 23 + i%]
  NEXT
  i% = 22                             ' cursor goes behind the last non-blank letter
  WHILE name_buf[i%] = 0 AND i% <> 0
    i% = i% - 1
  WEND
  IF i% <> 22 THEN i% = i% + 1
  name_cursor_col% = i%

sg_cursor:
  CALL draw_name_cursor               ' blinks
  @mov ah,1
  @int &H16
  IF no key THEN
    @mov dl,&HC8
    CALL delay
    GOTO sg_cursor
  ENDIF
  @xor ah,ah
  @int &H16
  IF ah = %ScanEsc THEN               ' keep the edited name, leave
    FOR i% = 0 TO 22
      slot_names[save_slot% * 23 + i%] = name_buf[i%]
    NEXT
    GOTO sg_exit
  ENDIF
  IF ah = %ScanBkSp THEN              ' Backspace
    IF name_cursor_col% = 0 THEN GOTO sg_cursor
    IF name_cursor_col% = 22 THEN
      IF slot_names[save_slot% * 23 + 22] = 0 THEN GOTO sg_bs_move
      slot_names[save_slot% * 23 + 22] = 0
      GOTO sg_bs_redraw
    ENDIF
sg_bs_move:
    name_cursor_col% = name_cursor_col% - 1
    slot_names[save_slot% * 23 + name_cursor_col%] = 0
sg_bs_redraw:
    CALL sg_redraw
    GOTO sg_cursor
  ENDIF
  IF ah = %ScanSpace THEN             ' Space: move right
    IF name_cursor_col% <> 22 THEN name_cursor_col% = name_cursor_col% + 1
    CALL sg_redraw
    GOTO sg_cursor
  ENDIF
  ' a letter?  search the A..Z scan-code table (26 entries, then 0)
  i% = 0
  c% = 1
  WHILE i% <> 27
    IF ah = letter_scancodes[i%] THEN GOTO sg_letter
    c% = c% + 1
    i% = i% + 1
  WEND
  IF ah <> %ScanEnter THEN GOTO sg_cursor     ' Enter here = save

  ' ---- write the 400-byte record: DATA:0 is used as the file image
  @mov ax,DATA
  @mov ds,ax
  @mov ax,DATA
  @mov es,ax
  @mov di,0
  @mov si,0
  FOR i% = 1 TO 23                    ' 23 name bytes of the selected slot
    @mov al,byte ptr ds:[slot_names[di]]
    @mov byte ptr es:[si],al
    @inc di
    @inc si
  NEXT
  @mov ax,SPR                         ' 68 words of player state (0xADA8)
  @mov ds,ax
  @mov di,0
  FOR i% = 1 TO 68
    @mov ax,word ptr ds:[save_table_spr[di]]
    @mov word ptr es:[si],ax
    @add si,2
    @add di,2
  NEXT
  @mov ax,WORLD                       ' 62 words of enemy state (0xF61C)
  ' ... same copy loop
  @mov ax,DATA                        ' 29 words of animation state (0xFA1C)
  ' ... same copy loop
  ' ... then the block of whichever enemy is active (soldier / jeep / radio / jet / bomb)
  @mov dx,OFFSET sgame_name[save_slot% + 1]     ' "sgame1.hc" + 10 * slot
  @xor cx,cx
  @mov ah,&H3C                        ' create
  @int &H21
  @xchg bx,ax
  @mov cx,400                         ' 400 bytes
  @mov dx,0                           ' from DATA:0
  @mov ah,&H40
  @int &H21
  @mov ah,&H3E                        ' close
  @int &H21
  GOTO sg_exit

sg_letter:
  slot_names[save_slot% * 23 + name_cursor_col%] = c%       ' 1 = A .. 26 = Z
  IF name_cursor_col% <> 22 THEN name_cursor_col% = name_cursor_col% + 1
  CALL sg_redraw
  GOTO sg_cursor

sg_redraw:                            ' repaint the slot screen (VGA is overwritten by the cursor)
  CALL wait_vretrace
  CALL show_backbuffer
  CALL draw_slots_bg
  CALL draw_slot_names
  CALL draw_menu_arrow
END SUB

SUB load_game_screen  ' [0C90]
  ' ... slot selection exactly as in save_game_screen, with "hclsots.a" (0xE732)
  ' On Enter:
  @mov ax,DATA
  @mov ds,ax
  save_slot% = bx%
  @mov si,0                           ' seek 0
  @mov dx,&HF884                      ' "sgame1.hc" (+ 10 * slot)
  FOR i% = 1 TO save_slot%
    @add dx,10
  NEXT
  @mov di,0                           ' -> DATA:0
  CALL loadfile
  @mov si,0
  @mov ax,DATA
  @mov es,ax
  @mov di,&HF992                      ' slot_names + 23 * slot
  FOR i% = 1 TO save_slot%
    @add di,23
  NEXT
  FOR i% = 1 TO 23                    ' name
    @mov al,byte ptr es:[si]
    @mov byte ptr ds:[slot_names - &HF992[di]],al   ' (slot_names[di])
    @inc si
    @inc di
  NEXT
  @mov ax,SPR                         ' 68 words -> player state (0xADA8)
  @mov ds,ax
  @mov di,0
  FOR i% = 1 TO 68
    @mov ax,word ptr es:[si]
    @mov word ptr ds:[save_table_spr[di]],ax
    @add si,2
    @add di,2
  NEXT
  @mov ax,WORLD                       ' 62 words -> enemy state (0xF61C)
  ' ... same loop (0x3E words)
  @mov ax,DATA                        ' 29 words -> animation state (0xFA1C)
  ' ... same loop (0x1D words)
  ' ... then the saved enemy kind (1..5): restore its block, reload its sprites
  '     (bomb_load_sprites / jet_load_sprites / ...) and switch all other enemies off
END SUB

' ============================================================================
'  GAME SET-UP
' ============================================================================

SUB new_game_init  ' [103B]  reset every variable of the game (about 160 stores)
  @mov ax,SND2
  @mov ds,ax
  @mov ax,1
  @mov word ptr ds:[&HFCF1],ax
  @xor si,si
  @mov di,0
  @mov dx,&HFBF9                      ' "mslexp.dwd" -> SND2:0
  CALL loadfile
  @mov ax,DATA
  @mov ds,ax
  @mov si,2
  @mov di,&HA410
  @mov dx,&HF863                      ' "gexpl1.a"
  CALL loadfile
  anim_base% = 0
  @mov di,bp
  @mov word ptr ds:[&HFA1A],di
  @mov si,2
  @add di,&HA410
  @mov dx,&HF86C                      ' "gexpl2.a"
  CALL loadfile

  quit_flag% = 0
  score% = 0
  explosion_flag% = 0 : explosion_flag2% = 0
  hit_anim_flag% = 0 : enemy_hit_flag% = 0 : death_anim_flag% = 0
  last_timer% = 0
  demo_key@ = 0
  scroll_down_cnt% = 0 : scroll_h_cnt% = 0 : scroll_up_cnt% = 0
  key_ctrl@ = 0 : key_alt@ = 0
  game_mode% = 0
  level% = 0
  kills% = 0
  score_anim_cnt% = 0 : score_speed% = 0
  digit_hund% = 0 : digit_tens% = 0 : digit_ones% = 0

  ' --- enemy state (WORLD): everything idle / zero
  radio_lives% = 0 : radio_dead% = 0
  bomb_active% = 0 : bomb_exploding% = 0
  jet_active% = 0
  soldier_anim_cnt% = 0 : soldier_active% = 0
  jeep_dir% = 0 : gunner_dead% = 0 : gunner_busy% = 0 : jeep_active% = 0 : jeep_anim_cnt% = 0
  enemy_bomb_state% = 0 : flare_done% = 0
  radio_x% = 0 : radio_busy% = 0 : enemy_grenade_t% = 0 : radio_timer% = 0 : radio_dir% = 0
  enemy_x% = 120 : enemy_row% = 1
  enemy_screen_off% = 0 : enemy_move_timer% = 0 : enemy_dir% = 0
  enemy_proj_x% = 100 : enemy_proj_row% = 142
  enemy_action_busy% = 0 : enemy_action% = 0
  enemy_active% = 0 : enemy_anim_cnt% = 0
  input_flags% = 0 : enemy_think_timer% = 0
  kills_this_round% = 3               ' hardest setting until the first tick recomputes it
  hist_idx% = 0

  ' --- player state (SPR)
  demo_phase% = 0 : demo_phase_cnt% = 0 : demo_key2% = 0 : demo_timer% = 0 : demo_walk_cnt% = 0
  knife_dir% = 0 : knife_timer% = 0
  scroll_state% = 0 : bomb_state% = 0 : clip_rows% = 0
  weapon_sprite% = 0 : weapon_ammo% = 0 : current_weapon% = 0
  busy% = 0 : standing% = 0 : dead% = 0
  weapon1_state% = 70                 ' machine-gun ammunition
  weapon2_state% = 4 : weapon3_state% = 4 : weapon4_state% = 2 : weapon5_state% = 4

  IF demo_flag% = 0 OR registered@ <> 1 THEN      ' demo and unregistered copies:
    weapon3_state% = 0                            ' no missiles / bazooka
    weapon4_state% = 0
    weapon5_state% = 0
  ENDIF
END SUB

SUB init_player  ' [3687]
  @mov ax,SPR
  @mov ds,ax
  player_x% = 125
  knife_height% = 120
  CALL player_calc_offset              ' -> player_screen_off%
  dead% = 0
  standing% = 0                        ' starts crouched in the trench
  @mov ax,word ptr ds:[&HADA2]         ' frame of the crouched soldier
  player_sprite% = ax
  demo_phase% = 0
END SUB

SUB pick_enemy_level  ' [2048]  choose the next enemy from the kill-count tables
  k% = kills%
  IF demo_flag% = 0 THEN               ' demo: always the full mix
    k% = 30
  ELSEIF registered@ = 0 THEN          ' unregistered copy: variety capped at 15
    k% = k% AND 15
  ENDIF
  speed% = 200 + 100 * kills_this_round%        ' -> WORLD:0xF523  (animation speed base)
  CALL random_bx
  @and bx,15
  IF k% >= 30 THEN
    t% = tbl30[bx]                     ' WORLD:0xF50F : 0 1 2 3 4 0 1 2 3 4 0 1 2 3 4 3
  ELSEIF k% >= 20 THEN
    t% = tbl20[bx]                     ' WORLD:0xF4FF : 2 3 4 2 3 4 2 3 4 2 3 4 2 3 4 2
  ELSE
    t% = tbl10[bx]                     ' WORLD:0xF4EF : 4 4 4 4 ... (radio operators only)
  ENDIF
  IF t% = last_type% THEN              ' never the same type twice: take the next entry
    @inc bx
    IF bx > 15 THEN bx = 0
    t% = <the same table again at index bx>
  ENDIF
  last_type% = t%                      ' WORLD:0xF51F
  enemy_level% = t%
  IF t% <= 1 THEN
    soldier_anim_cnt% = speed%         ' sandbag soldier
  ELSEIF t% = 4 THEN
    @mov word ptr ds:[&HF533],ax       ' radio operator spawn counter
  ELSE
    jeep_anim_cnt% = speed%            ' jeep
  ENDIF
END SUB

SUB game_over_start  ' [1B29]  last life lost: "GAME OVER"
  CALL FAR dwsInit
  @mov ax,DATA
  @mov ds,ax
  level% = kills%
  kills% = kills% + 1
  @mov si,0
  @mov di,&HA410
  @mov dx,&HF875                      ' "num.hc" -> sprite buffer (big digits)
  CALL loadfile
  game_mode% = 3
  @xor si,si
  @xor di,di
  @mov dx,&HF8DB                      ' "hcbg5.pcx"
  CALL loadfile
  CALL pcx_to_scratch
  @mov ax,WORLD
  @mov ds,ax
  @mov si,2
  @mov di,&H8728
  @mov dx,&HF4BE                      ' "hcgover1.a" -> G A M E O V E R (8 frames)
  CALL loadfile
  intro_frame% = 0
  intro_step% = 8
  intro_timer% = 8
  intro_speed% = 8
  intro_pos% = &H6452
  @mov ax,SND4
  @mov ds,ax
  @xor si,si
  @mov di,&H1540
  @mov dx,&H305A                      ' "gover2.dwd"
  CALL loadfile
  CALL snd_gover2
END SUB

SUB game_over_anim  ' [1BB0]  one letter of GAME OVER per step, then score roll-up
  @mov ax,WORLD
  @mov ds,ax
  IF intro_timer% <> 0 THEN
    intro_timer% = intro_timer% - 1
    CALL blit_intro_sprite
    GOTO go_done
  ENDIF
  intro_timer% = intro_speed%
  CALL blit_intro_sprite             ' advances SI along the 8 frames
  intro_frame% = si
  CALL snd_gover2                     ' beep per letter
  intro_step% = intro_step% - 1
  IF intro_step% = 4 THEN intro_pos% = intro_pos% + 10     ' the gap between GAME and OVER
  intro_pos% = intro_pos% + 15
  IF intro_step% = 1 THEN
    intro_timer% = 125
    @mov ax,SND2
    @mov ds,ax
    @xor si,si
    @xor di,di
    @mov dx,&HFC0F                    ' "endcnt.dwd"
    CALL loadfile
    CALL snd_hcopt_play2
    CALL snd_endcnt
    @mov ax,DATA
    @mov ds,ax
    scroll_down_cnt% = 75             ' scroll the picture down
    GOTO go_done
  ENDIF
  IF intro_step% = 0 THEN
    @mov ax,DATA
    @mov ds,ax
    game_mode% = 2                    ' score roll-up
    @xor si,si
    @xor di,di
    @mov dx,&HF820                    ' "hcrank1.pcx" (rank chart)
    CALL loadfile
    CALL pcx_to_scratch
    @mov ax,SND4
    @mov ds,ax
    @xor si,si
    @mov di,&H1540
    @mov dx,&H3084                    ' "deadcnt3.dwd"
    CALL loadfile
  ENDIF
go_done:
END SUB

' ============================================================================
'  ENEMIES
' ============================================================================

SUB spawn_radio  ' [28E9]  enemy type 4: the radio operator (erad.a)
  @mov ax,WORLD
  @mov ds,ax
  CALL radio_load_sprites
  radio_dead% = 0
  radio_lives% = 9                     ' nine hits
  @mov word ptr ds:[&HF525],7 : @mov word ptr ds:[&HF527],7     ' animation speeds
  @mov word ptr ds:[&HF529],5 : @mov word ptr ds:[&HF52B],5
  ' sprites from WORLD:0xF53B / 0xF53F
  CALL random_bx
  @and bx,14
  @mov ax,word ptr ds:[&HF547 + bx]   ' one of eight x positions
  IF enemy_active% <> 0 THEN          ' do not stand in front of the other enemy
    FOR i% = 0 TO 39
      IF x% - 20 + i% = enemy_x% THEN
        IF enemy_x% > 120 THEN x% = x% + 35 ELSE x% = x% - 70
        GOTO sr_done
      ENDIF
    NEXT
  ENDIF
sr_done:
  radio_x_pos% = x%
  ' ... radio_calc_pos -> screen offset, radio_active, sounds
END SUB

SUB spawn_soldier  ' [2117]  enemy types 0/1: red-shirted soldier (sbmrl.hc / sbmrr.hc)
  @mov ax,WORLD
  @mov ds,ax
  CALL soldier_load_sprites
  @mov word ptr ds:[&HF5A5],4 : @mov word ptr ds:[&HF5A7],4
  @mov word ptr ds:[&HF5A9],8 : @mov word ptr ds:[&HF5AB],8
  soldier_active% = 1
  IF side% = 0 THEN                    ' WORLD:0xF5A1: which side to appear from
    soldier_pos% = &H1158
  ELSE
    soldier_pos% = &H128E
  ENDIF
  FOR i% = 1 TO kills_this_round%      ' harder: further up the screen (closer to the wall)
    soldier_pos% = soldier_pos% - &H500
  NEXT
  CALL snd_load_airsprt
  ' ...
END SUB

SUB spawn_jeep  ' [2D76]  enemy types 2/3: jeep with gunner and driver
  @mov ax,WORLD
  @mov ds,ax
  IF enemy_level% = 2 THEN jeep_dir% = 0 ELSE jeep_dir% = 1
  CALL jeep_load_sprites              ' jeepr.hc / jeepl.hc
  gunner_dead% = 0
  gunner_busy% = 0
  ' ... five animation-speed groups for gunner, driver and wheels (see listing)
  IF jeep_dir% <> 0 THEN
    jeep_x% = 320                      ' enters from the right
    jeep_row% = 0
    jeep_draw_off% = &HA41F
  ELSE
    jeep_x% = 0                        ' enters from the left
    jeep_row% = 0
    jeep_draw_off% = &HA2F8
  ENDIF
  jeep_active% = 1
  CALL snd_jmgun
END SUB

SUB enemy_choose_action  ' [522D]  start the animation of the action chosen by the tick logic
  @mov ax,WORLD
  @mov ds,ax
  IF enemy_action_busy% <> 0 THEN GOTO ea_done
  IF enemy_action% = 0 THEN            ' throw the knife
    ea_speed% = 3 : ea_speed2% = 3 : ea_speed3% = 2 : ea_speed4% = 0
    ea_sprite% = 0 : ea_sprite2% = 0
    ' ... sprite pointers from SPR (enemy pose table)
    CALL enemy_knife_move
    CALL snd_snd3_4
    CALL player_hit_by_mg
    IF (input_flags% AND &H3F) <= 1 THEN CALL snd_snd3_?
  ELSEIF enemy_action% = 1 THEN        ' machine gun (30 rounds: WORLD:0xF676 = 30)
    ea_speed% = 5 : ea_speed2% = 5 : ea_speed3% = 8 : ea_speed4% = 8
    ea_sprite% = <WORLD:0xF5FE>
    ' ... muzzle position = enemy_screen_off% + 0x3D4, fire pattern 4/4/2/2
  ELSEIF enemy_action% = 2 THEN        ' grenade (needs the previous one to be gone)
    IF enemy_grenade_t% <> 0 THEN GOTO ea_done
    ea_speed% = 6 : ea_speed2% = 6 : ea_speed3% = 10 : ea_speed4% = 7
    enemy_grenade_t% = 25
    enemy_grenade_x% = enemy_screen_off%
  ELSEIF enemy_action% = 3 THEN        ' radio: call the chopper / air strike
    IF enemy_bomb_state% <> 0 THEN GOTO ea_done
    ea_speed% = 2 : ea_speed2% = 2 : ea_speed3% = 4 : ea_speed4% = 50
    enemy_bomb_x% = enemy_screen_off% + &HC91
    enemy_bomb_state% = 1
    CALL snd_chpblade                  ' helicopter
  ELSEIF enemy_action% = 4 THEN        ' flare (marks the player for an air strike)
    IF flare_done% <> 0 THEN GOTO ea_done
    ea_speed% = 6 : ea_speed2% = 6 : ea_speed3% = 6 : ea_speed4% = 5
    @mov word ptr ds:[&HF630],15
    flare_pos% = enemy_screen_off% + &H1062
    CALL snd_load_sbyell
  ENDIF
  enemy_action_busy% = 1
ea_done:
END SUB

SUB enemy_decide_move  ' [4B94]  pick a horizontal move when the enemy is idle
  @mov ax,WORLD
  @mov ds,ax
  IF enemy_action_busy% <> 0 THEN GOTO em_done
  x_history[hist_idx%] = enemy_x%      ' remember the last four positions
  hist_idx% = hist_idx% + 2
  IF hist_idx% = 8 THEN hist_idx% = 0
  ' four ticks at x >= 95 -> walk left; four ticks at 0 < x <= 95 -> walk right
  IF all_four(x_history, 95, 1) THEN
    enemy_dir% = 1 : enemy_move_timer% = 35 : GOTO em_start
  ENDIF
  IF all_four(x_history, 95, 2) THEN
    enemy_dir% = 2 : enemy_move_timer% = 35 : GOTO em_start
  ENDIF
  CALL random_bx
  @and bx,30                           ' even index 0..30 into the 16-word tables
  IF enemy_x% >= 145 THEN
    enemy_dir% = 1
  ELSEIF enemy_x% <= 20 THEN
    enemy_dir% = 2
  ELSE
    enemy_dir% = move_dir[bx]          ' WORLD:0xF726 : 1 2 1 2 1 2 ...  (1 = left, 2 = right)
  ENDIF
  enemy_move_timer% = move_len[bx]     ' WORLD:0xF704 : 15 12 10 13 25 21 30 33 7 5 33 36 20 20 0 12
em_start:
  enemy_anim_cnt% = 1
  ea_speed% = 8 : ea_speed2% = 8 : ea_speed3% = 3 : ea_speed4% = 3
  ea_sprite% = <WORLD:0xF5FA> : ea_sprite2% = <WORLD:0xF5FC>     ' walking poses
  enemy_think_timer% = 0
  enemy_action_busy% = 1
em_done:
END SUB

SUB enemy_respawn  ' [572C]  a fresh radio operator at a random place (x >= 35)
  @mov ax,WORLD
  @mov ds,ax
  CALL random_bx
  @and bx,&H8F
  IF bx <= 35 THEN bx = 35
  enemy_x% = bx
  enemy_row% = 1
  CALL radio_calc_pos
  enemy_active% = 0
  enemy_anim_cnt% = 0
  ea_sprite% = <WORLD:0xF5F8>
END SUB

SUB enemy_animate  ' [576A]  advance the current action animation one step
  @mov ax,WORLD
  @mov ds,ax
  IF pause_cnt% <> 0 THEN              ' WORLD:0xF692: ticks to hold the pose
    pause_cnt% = pause_cnt% - 1
    CALL blit_radio_clip
    GOTO en_done
  ENDIF
  IF ea_speed3% <> 0 THEN
    ea_speed3% = ea_speed3% - 1
    CALL blit_radio_clip
    GOTO en_done
  ENDIF
  ea_speed3% = ea_speed4%
  CALL blit_radio_clip               ' returns SI = next sprite offset
  ea_sprite% = si
  ea_speed% = ea_speed% - 1
  IF ea_speed% <> 0 THEN GOTO en_done
  pause_cnt% = kills_this_round%      ' difficulty: the easier, the longer the pose is held
  IF pause_cnt% = 0 THEN pause_cnt% = 1
  hold2% = pause_cnt% * 64             ' WORLD:0xF694
  enemy_action_busy% = 0              ' action finished
  ea_sprite% = ea_sprite2%            ' back to the idle pose
  IF radio_busy% <> 0 THEN
    CALL enemy_respawn
  ELSEIF enemy_anim_cnt% <> 0 THEN
    enemy_active% = enemy_anim_cnt% \ 2
    enemy_anim_cnt% = 0
  ENDIF
en_done:
END SUB

' ============================================================================
'  WEAPONS
' ============================================================================

SUB skip_locked_weapon  ' [683B]  after ALT: skip weapons that are still locked
  @mov ax,SPR
  @mov ds,ax
  @mov bx,word ptr ds:[current_weapon%]
  @mov ax,DATA
  @mov ds,ax
  IF bx = 4 THEN
    IF kills% <= 29 THEN bx = 5        ' bazooka needs 30 kills
  ELSEIF bx = 3 THEN
    IF kills% <= 19 THEN bx = 5        ' missile needs 20
  ELSEIF bx = 2 THEN
    IF kills% <= 9 THEN bx = 5         ' grenade needs 10
  ENDIF
  @mov ax,SPR
  @mov ds,ax
  @mov word ptr ds:[current_weapon%],bx
END SUB

SUB check_weapon_unlock  ' [4230]  called after every kill: announce a newly unlocked weapon
  k% = kills%
  IF k% = 10 THEN
    banner_timer% = 150                ' SPR:0xAD4E - "GRENADES ENABLED" for 150 ticks
    banner_sprite% = banner1%
  ELSEIF k% = 20 THEN
    banner_timer% = 150
    banner_sprite% = banner2%          ' "MISSILES ENABLED"
  ELSEIF k% = 30 THEN
    banner_timer% = 150
    banner_sprite% = banner3%          ' "BAZOOKA ENABLED"
  ENDIF
END SUB

SUB check_resupply  ' [427C]
  IF kills% = 10 THEN CALL pick_enemy_level
END SUB

SUB player_fire_weapon  ' [5420]
  ' CTRL while standing.  current_weapon selects one of six blocks:
  '   0 knife      -> knife_setup / knife_throw_anim (infinite)
  '   1 machine gun-> mg_setup / mg_bullet_anim (weapon_ammo--)
  '   2 grenade    -> grenade_setup / grenade_anim
  '   3 missile    -> enemy_bazooka_setup-like player variant / bazooka_anim
  '   4 bazooka    -> ...
  '   5 (fallback) -> nothing / knife again
  ' Each block decrements weaponN_state, sets the projectile variables and plays
  ' its sound (snd_jmgun, snd_load_bzkfire, snd_load_bombexp ...).  Full listing: 0x5420-0x572B.
END SUB

' ============================================================================
'  SOUND  -  one tiny wrapper per sound, all calling the DiamondWare toolkit
' ============================================================================
' A "play record" is 32 bytes:  +0 far pointer to the sample, +4 parameter word,
' +6 word the wrapper increments before each play, +8 word (<= 9), +10 handle
' filled in by STK.  Sounds that live in a bank are played directly; the
' "load" wrappers read the .dwd from disk into SND2:0x878C first.

SUB snd_mslexp  ' [4423]  missile explosion (bank) - the pattern for all bank sounds
  @mov ax,SND1
  @mov ds,ax
  @mov ax,word ptr ds:[&HE7BE]         ' record at SND1:0xE7B8, counter at +6
  @inc ax
  @mov word ptr ds:[&HE7BE],ax
  @push ds
  @push &HE7B8
  CALL FAR dwsdPlaySample              ' 06F4:0DA0
END SUB

SUB snd_load_airsprt  ' [452D]  the pattern for all on-demand sounds
  @mov ax,SND2
  @mov ds,ax
  @xor si,si
  @mov di,&H878C
  @mov dx,&HFC36                       ' "airsprt.dwd"
  CALL loadfile
  @mov ax,2
  @mov word ptr ds:[&HFCF1],ax         ' record at SND2:0xFCED, parameter +4 = 2
  @push ds
  @push &HFCED
  CALL FAR dwsdPlaySample
END SUB

SUB snd_menu_beep  ' [4558]
  @mov ax,SND2
  @mov ds,ax
  @mov ax,word ptr ds:[&HFCF3]
  @inc ax
  @mov word ptr ds:[&HFCF3],ax
  @push ds
  @push &HFCED                        ' "hcopt.dwd", loaded into SND2:0x878C by main_menu
  CALL FAR dwsdPlaySample
END SUB

SUB snd_stop_sample  ' [45CE]
  @mov ax,SND2
  @mov ds,ax
  @push ds
  @push &H878C
  CALL FAR dwsdStopSample             ' 06F4:0EAC
END SUB

' Wrapper                     Segment  Record    Sound
' --------------------------- -------- -------- -----------------------------------------------------
' snd_mslexp      [4423]      SND1     E7B8      mslexp.dwd      (missile explosion)
' snd_endcnt      [443F]      SND1     E7D8      endcnt.dwd
' snd_goverend     [445B]      SND1     E7F8      goverend.dwd
' snd_chpblade     [4477]      SND1     E818      chpblade.dwd   (helicopter)
' snd_chponway     [4493]      SND1     E838      chponway.dwd
' snd_sbmrwarn     [44AF]      SND1     E858      sbmrwarn.dwd
' snd_hcopt_play   [44CB]      SND2     FCAD      (increments +6)
' snd_play_7       [44E7]      SND2     FCAD
' snd_hcopt_play2  [44FC]      SND2     FCAD
' snd_sbyell_play  [4511]      SND2     FCCD      sbyell.dwd
' snd_load_airsprt [452D]      SND2     FCED      airsprt.dwd  (load + parameter 2)
' snd_menu_beep    [4558]      SND2     FCED      hcopt.dwd    (increments +6)
' snd_load_roger   [4578]      SND2     FCED      roger.dwd    (load)
' snd_play_airsprt [45A3]      SND2     FCED      airsprt.dwd  (load)
' snd_stop_sample  [45CE]      SND2     878C      dwsdStopSample
' snd_play_roger   [45E1]      SND2     FCED      roger.dwd    (load)
' snd_load_chpblade[460C]      SND2     FCED      chpblade.dwd (load)
' snd_load_bombfal1[4637]      SND2     FCED      bombfal1.dwd (load)
' snd_load_chponway[4662]      SND2     FCED      chponway.dwd (load)
' snd_load_bombexp [468D]      SND2     FCED      bombexp.dwd  (load)
' snd_load_bzkfire [46B8]      SND2     FCED      bzkfire.dwd  (load)
' snd_load_sbmrwarn[46E3]      SND2     FCED      sbmrwarn.dwd (load)
' snd_load_sbyell  [470E]      SND2     FD0D      sbyell.dwd   (increments +6)
' snd_snd3_0       [472A]      SND3     9716      snd3.hc bank
' snd_snd3_?       [4746]      SND3     9736      snd3.hc bank
' snd_snd3_1       [4762]      SND3     9756      snd3.hc bank
' snd_snd3_2       [477E]      SND3     9776      snd3.hc bank
' snd_snd3_3       [479A]      SND3     97D6      snd3.hc bank
' snd_snd3_4       [47BE]      SND3     9796      snd3.hc bank
' snd_snd3_5       [47E2]      SND3     97B6      snd3.hc bank
' snd_jmgun        [47FE]      SND4     3091      jmgun.dwd     (jeep machine gun)
' snd_sbmrfoot     [4818]      SND4     30B1      sbmrfoot.dwd
' snd_sbmrfoot_play [4832]     SND4     30B1      sbmrfoot.dwd
' snd_gover2        [4845]      SND4     30D1      gover2.dwd    (beep)

' ============================================================================
'  THE WORLD UPDATE   timer_tick  [688C]  - runs once per STK timer tick
' ============================================================================
' Short names used below for variables that have no descriptive name yet:
'   phase_flag%      SPR:0xAD3E     enemy_ready%     SPR:0xAE1C     busy2%         SPR:0xAE2C
'   weapon_lock%     SPR:0xAE2E     banner_timer%    SPR:0xAD4E     banner_sprite% SPR:0xAD50
'   banner1..3%      SPR:0xAD48/4A/4C
'   pause_cnt%       WORLD:0xF692   hold2%           WORLD:0xF694   resupply_cnt%  WORLD:0xF634
'   think_flag%      WORLD:0xF696   radio_spawn_cnt% WORLD:0xF533   jet_timer%     WORLD:0xF585
'   bomb_timer%      WORLD:0xF579   knife2_flag%     WORLD:0xF664   flare_cnt%     WORLD:0xF630
'   grenade_cnt%     WORLD:0xF63C   mg_rounds%       WORLD:0xF676   mg_flag%       WORLD:0xF682
'   act00/tim00      WORLD:0xF698 / 0xF6AA   act10/tim10  0xF6BC / 0xF6CE   act20/tim20  0xF6E0 / 0xF6F2
'   last_action%     WORLD:0xF748   move_len[]       WORLD:0xF704   move_dir[]     WORLD:0xF726
'   x_history[]      WORLD:0xF74C   tbl10/20/30[]    WORLD:0xF4EF / 0xF4FF / 0xF50F   last_type%  0xF51F
SUB timer_tick
  CALL copy_bg_to_backbuf              ' clean background into the back buffer

  ' ---- demo script (skipped in a real game) ------------------------------ [689E]
  IF demo_flag% = 1 THEN GOTO demo_end
  IF game_mode% = 0 THEN
    IF (scroll_state% AND &H3F) <= &H1F THEN CALL blit_60_to_backbuf   ' walking player frame
  ENDIF
  IF demo_timer% <> 0 THEN
    demo_timer% = demo_timer% - 1
    demo_key@ = 0
    GOTO demo_end
  ENDIF
  IF dead% <> 0 THEN GOTO demo_end
  IF demo_phase% = 0 THEN              ' stand up and provoke the enemy
    CALL random_bx
    @and bx,14
    @mov ax,word ptr ds:[&HAD52 + bx]
    @mov word ptr ds:[&HAE16],ax
    CALL demo_enemy_walk
    phase_flag% = 1                    ' SPR:0xAD3E
    demo_key@ = %ScanUp
    GOTO demo_end
  ELSEIF demo_phase% = 1 THEN          ' wait until the enemy is lined up, then fire
    IF enemy_ready% = 0 THEN GOTO demo_end       ' SPR:0xAE1C
    demo_timer% = 40
    phase_flag% = 2
    key_ctrl@ = 4                      ' CTRL pressed = fire
    GOTO demo_end
  ELSEIF demo_phase% = 2 THEN          ' duck
    phase_flag% = 3
    demo_timer% = 40
    demo_key@ = %ScanDown
    GOTO demo_end
  ELSEIF demo_phase% = 3 THEN          ' choose a walking direction
    phase_flag% = 4
    demo_phase_cnt% = 10
    CALL random_bx
    @and bx,1
    IF bx = 0 THEN demo_key2% = %ScanLeft ELSE demo_key2% = %ScanRight
    demo_key@ = bl                     ' the direction
    GOTO demo_end
  ELSEIF demo_phase% = 4 THEN          ' walk ten steps of four ticks
    demo_timer% = 4
    demo_key@ = demo_key2%
    demo_phase_cnt% = demo_phase_cnt% - 1
    IF demo_phase_cnt% = 0 THEN
      phase_flag% = 0
      demo_key@ = 0
    ENDIF
  ENDIF
demo_end:

  ' ---- screen effects ----------------------------------------------------- [69C3]
  scroll_flags% = scroll_flags% + 1
  IF scroll_up_cnt% <> 0 THEN
    IF (scroll_flags% AND 3) = 0 THEN CALL flash_white     ' white hit flash, every 4th tick
    scroll_up_cnt% = scroll_up_cnt% - 1
  ENDIF
  IF scroll_down_cnt% <> 0 THEN
    CALL scroll_v
    scroll_down_cnt% = scroll_down_cnt% - 1
  ENDIF
  IF scroll_h_cnt% <> 0 THEN
    CALL scroll_h_small
    scroll_h_cnt% = scroll_h_cnt% - 1
  ENDIF

  ' ---- non-play modes only run their own animation ------------------------
  IF game_mode% = 3 THEN
    CALL game_over_anim
    GOTO tick_present
  ELSEIF game_mode% = 2 THEN
    CALL roll_score_up
    CALL update_hit_flash
    GOTO tick_present
  ELSEIF game_mode% <> 0 THEN
    GOTO tick_present
  ENDIF

  ' ---- playing ------------------------------------------------------------
  IF hit_anim_flag% <> 0 THEN CALL knife_anim              ' the player's thrown knife

  ' difficulty from the kill count
  d% = 3
  IF kills% >= 6 THEN d% = 2
  IF kills% >= 26 THEN d% = 1
  IF kills% >= 51 THEN d% = 0
  kills_this_round% = d%

  IF resupply_cnt% <> 0 THEN                              ' WORLD:0xF634: radio->chopper countdown
    resupply_cnt% = resupply_cnt% - 1
    IF resupply_cnt% = 0 THEN CALL snd_snd3_5             ' ammo pack arrives
  ENDIF
  IF radio_timer% <> 0 THEN CALL radio_call_airstrike
  input_flags% = input_flags% + 1

  ' ---- the enemy's brain --------------------------------------------------
  IF enemy_action_busy% = 0 THEN
    IF enemy_active% <> 0 THEN
      enemy_think_timer% = enemy_think_timer% - 1
      IF enemy_think_timer% = 0 THEN
        CALL enemy_choose_action                         ' act
      ELSE
        CALL enemy_decide_move                           ' move
      ENDIF
    ELSEIF think_flag% = 0 THEN                           ' WORLD:0xF696
      think_flag% = 1
      CALL random_bx
      @and bx,14                                         ' one of eight actions, no repeat
      IF demo_flag% = 0 THEN                              ' demo starts one table higher
        IF kills% >= 20 THEN
          a% = act20[bx] : enemy_think_timer% = tim20[bx]  ' WORLD:0xF6E0 / 0xF6F2
        ELSE
          a% = act10[bx] : enemy_think_timer% = tim10[bx]  ' WORLD:0xF6BC / 0xF6CE
        ENDIF
      ELSEIF kills% >= 20 THEN
        a% = act20[bx] : enemy_think_timer% = tim20[bx]
      ELSEIF kills% >= 10 THEN
        a% = act10[bx] : enemy_think_timer% = tim10[bx]
      ELSE
        a% = act00[bx] : enemy_think_timer% = tim00[bx]  ' WORLD:0xF698 / 0xF6AA
      ENDIF
      IF a% = last_action% THEN ... next entry ...        ' WORLD:0xF748
      last_action% = a%
      enemy_action% = a%
    ENDIF
    IF enemy_move_timer% <> 0 THEN
      enemy_move_timer% = enemy_move_timer% - 1
      CALL radio_walk
    ELSEIF hold2% = 0 THEN
      CALL enemy_start_airstrike
    ELSE
      hold2% = hold2% - 1
    ENDIF
  ENDIF
  IF enemy_action_busy% <> 0 THEN
    CALL enemy_animate
  ELSE
    CALL blit_radio_clip
  ENDIF

  ' ---- jets, bombs, the radio operator, the jeep, the sandbag soldier -----
  IF jet_active% <> 0 THEN
    CALL jet_update
  ELSEIF jet_timer% <> 0 THEN                             ' WORLD:0xF585
    jet_timer% = jet_timer% - 1
    IF jet_timer% = 0 THEN CALL spawn_jet
  ELSEIF bomb_exploding% <> 0 THEN
    CALL bomb_explosion_anim
  ELSEIF bomb_active% <> 0 THEN
    CALL bomb_update
  ELSEIF bomb_timer% <> 0 THEN                            ' WORLD:0xF579
    bomb_timer% = bomb_timer% - 1
    IF bomb_timer% = 0 THEN CALL spawn_bomb
  ELSEIF radio_lives% <> 0 THEN
    CALL radio_animate
  ENDIF
  IF radio_spawn_cnt% <> 0 THEN                           ' WORLD:0xF533
    radio_spawn_cnt% = radio_spawn_cnt% - 1
    IF radio_spawn_cnt% = 0 THEN CALL spawn_radio
  ENDIF
  IF jeep_active% <> 0 THEN
    CALL jeep_gunner_animate
    CALL jeep_gunner_shoot
    CALL jeep_draw
  ELSEIF jeep_anim_cnt% <> 0 THEN
    jeep_anim_cnt% = jeep_anim_cnt% - 1
    IF jeep_anim_cnt% = 0 THEN CALL spawn_jeep
  ENDIF
  IF death_anim_flag% <> 0 THEN CALL soldier_death_anim
  IF soldier_active% <> 0 THEN CALL soldier_animate
  IF soldier_anim_cnt% <> 0 THEN
    soldier_anim_cnt% = soldier_anim_cnt% - 1
    IF soldier_anim_cnt% = 0 THEN CALL spawn_soldier
  ENDIF

  ' ---- enemy projectiles and their animations -----------------------------
  IF knife2_flag% <> 0 THEN CALL enemy_knife_anim2       ' WORLD:0xF664
  IF enemy_bomb_state% <> 0 THEN CALL enemy_radio_anim   ' "bomb" = what the chopper drops
  IF flare_done% <> 0 THEN CALL enemy_flare_anim
  IF flare_cnt% <> 0 THEN                                ' WORLD:0xF630
    flare_cnt% = flare_cnt% - 1
    IF flare_cnt% = 0 THEN flare_done% = 1
  ENDIF
  IF grenade_cnt% <> 0 THEN                              ' WORLD:0xF63C
    grenade_cnt% = grenade_cnt% - 1
    IF grenade_cnt% = 0 THEN enemy_grenade_t% = 75
  ENDIF
  IF enemy_grenade_t% <> 0 THEN CALL enemy_grenade_anim
  IF mg_rounds% <> 0 THEN                                ' WORLD:0xF676 (30 when the MG fires)
    mg_rounds% = mg_rounds% - 1
    IF mg_rounds% = 0 THEN
      mg_flag% = 1                                      ' WORLD:0xF682
      CALL snd_mslexp
    ENDIF
  ENDIF
  IF mg_flag% = 1 THEN CALL enemy_knife_anim             ' (the flying projectile routine)

  ' ---- the player's weapons ----------------------------------------------- [6CFF]
  IF (scroll_flags% AND 1) = 0 THEN
    IF key_ctrl@ <> 0 THEN
      IF standing% <> 0 THEN CALL player_fire_weapon    ' CTRL = fire
    ELSEIF key_alt@ <> 0 THEN
      IF standing% = 0 AND NOT busy2% THEN              ' ALT = next weapon (only while down)
        current_weapon% = current_weapon% + 1
        IF current_weapon% >= 6 THEN current_weapon% = 0
        CALL skip_locked_weapon
        CALL player_sprite_by_pos
        weapon_lock% = 12                               ' SPR:0xAE2E
      ENDIF
    ENDIF
  ENDIF
  scroll_state% = scroll_state% + 1
  IF (scroll_state% AND &H1F) >= 12 AND banner_timer% <> 0 THEN
    banner_timer% = banner_timer% - 1
    CALL blit85_to_backbuf                             ' "... ENABLED" banner
  ENDIF
  ' grenade / missile / machine-gun / knife timers, each starting its animation:
  '   ADD8 -> grenade_anim (ADD0 = 90), ADCE -> bazooka_anim, SPR:ADB4 -> mg_bullet_anim,
  '   knife_timer -> knife_throw_anim, SPR:AE1A -> flare_anim, ADEA (350 ticks: yell at 0x15E,
  '   bomb at 50) -> bomb_fall_player_test / bomb_hit_player
  ' ...

  ' ---- the player and the HUD ---------------------------------------------
  ' (knife in hand while standing with weapon 0: blit50_to_backbuf2)
  IF busy% <> 0 THEN
    CALL player_death_anim
  ELSE
    CALL blit_player
    CALL player_sprite_by_pos
    ' weapon icon (SPR) at 0xEB26, "no ammunition" blinker at 0xE626 (sub_3B3C)
  ENDIF
  CALL draw_lives_icons
  CALL draw_score
  CALL draw_kill_counter
  IF enemy_hit_flag% <> 0 THEN CALL enemy_explosion_anim

tick_present:
  CALL wait_vretrace
  CALL show_backbuffer                  ' one frame per tick
END SUB

' ============================================================================
'  INDEX OF THE REMAINING ROUTINES  (one line each; see the annotated listing)
' ============================================================================
' Player
'   player_stand 4C7F, player_duck 4D32, player_walk_left 485F, player_walk_right 4879,
'   player_calc_offset 4894, blit_player 48B5, blit_player_clipped 4951, player_sprite_by_pos 3884,
'   aim_left 4A0E, aim_right 4A2F, knife_left 4A50, knife_right 4A6A, knife_calc_pos 4A85,
'   player_hit 36BF, player_hit2 3717, player_dies 37D8, player_death_anim 5BD6,
'   player_hit_by_mg 4DBB, _jet 4E03, _bomb 4E59, _radio 4EB4, _jeep 4F0F, player_duck_hit 4F71
' Player weapons (each: setup + anim + blit)
'   knife_setup 5FA5, knife_anim 5FF2, knife_throw_anim 4FBD, blit_projectile50 5C4B
'   mg_setup 6082, mg_bullet_anim 61C7, grenade_setup 60CF, grenade_anim 6122
'   bazooka_anim 625E, flare_anim 6375, weapon_key_handler 5CD4
' Enemy hits and deaths (called from the weapon animations when a projectile connects)
'   soldier_hit_knife 5083, _grenade 50CB, _mg 5126, _bazooka 5188
'   radio_hit_mg 2A43, _knife 2A86, _grenade 2AC9, _head 2B56, _bazooka 2BE1; radio_kill 2B0C,
'   radio_kill_head 2B97, radio_kill_bazooka 2C14; blit_radio 2C64
'   jeep_hit_mg 30AA, _knife 30FE, jeep_hit_driver 314F, jeep_kill 3192, jeep_gunner_kill 3209,
'   jeep_driver_kill 3255
'   enemy_kill_soldier 4117, _head 4172, _bazooka 41CA, enemy_explosion_anim 5F1D
' Enemy behaviour
'   soldier_load_sprites 2176, soldier_animate 21EE, soldier_move 2276, soldier_start_dying 2335,
'   soldier_death_anim 2383, soldier_hit_test 23F7, blit_soldier 244E
'   radio_load_sprites 28A8, radio_animate 2960, radio_calc_pos 40F6, radio_walk 40BB,
'   radio_call_airstrike 3F71, radio_call_anim 4366, blit_radio_clip 4291, enemy_start_airstrike 4AC7,
'   enemy_knife_calc_pos 4AA6, enemy_knife_move 51E3
'   jeep_load_sprites 2CEA, jeep_gunner_animate 2E4B, jeep_gunner_shoot 2EF1, jeep_draw 2FB8,
'   jeep_calc_clip 32F2, jeep_move 335F, jeep_calc_screen_pos 3407, jeep_hit_player_test 342D,
'   blit_jeep_clipped 34A3, blit_jeep_part 3561, blit_gunner 35FE, mg_fire 329B
'   jet_load_sprites 24FD, spawn_jet 251A, jet_update 2541, jet_calc_pos 25B6, jet_draw 25D5
'   bomb_load_sprites 2618, spawn_bomb 2635, bomb_update 26B4, bomb_fall 271C,
'   bomb_impact_setup 2755, bomb_hit_test_player 27A3, bomb_explosion_anim 27FE,
'   bomb_fall_player_test 375C, bomb_hit_player 3791
'   enemy_knife_anim 57F5, enemy_grenade_anim 58A1, enemy_radio_anim 5936, enemy_flare_anim 5A49,
'   enemy_knife_anim2 63C1, enemy_flare_setup 5E51, enemy_bazooka_setup 5E8E, enemy_radio_setup 5EDA,
'   blit_enemy_radio 5A90, blit_enemy50 5B4D
' Screen / HUD
'   blit_intro_sprite 1C62, update_hit_flash 1CF3, draw_hit_flash 1D4E, blit50_to_backbuf 390A,
'   blit_60_to_backbuf 3993, blit50_to_vga 3A23, blit85_to_backbuf 3AAC, blit50_cliprows 3BC5,
'   blit50_to_backbuf2 3EE8, draw_gamemenu_bg 1479, draw_slots_bg 1599, draw_about_art 13EA,
'   order_info_slides 16D3, demo_enemy_walk 6787
