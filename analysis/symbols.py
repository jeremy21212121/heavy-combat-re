#!/usr/bin/env python3
"""Symbol table for HC.EXE (image-relative addresses, code segment 0).
Filled in progressively while reverse engineering.  Addresses are ints."""

# ---- functions (offset in code seg 0) ----
FUNCS = {
    0x0000: 'MAIN',                     # program entry (0000-02C2: registration check) + main loop (02C3+)
    0x0597: 'menu_arrow_pos',           # DI = 0x4137 + 30*BX
    0x05B9: 'in_game_menu',             # 4 options: new game / order info / load game / save game
    0x072C: 'load_small_digits',        # snum.hc -> DATA:F230
    0x074B: 'load_alphabet',            # hca-z.a -> DATA:F230
    0x076C: 'draw_name_cursor',
    0x07B2: 'set_name_row',             # cursor base = 0x6A9C + 0x1540*slot
    0x07D2: 'blit_letter',             # RLE 50x10 glyph from alphabet[letter_off] (DATA:F230+DX), DI = dest
    0x085F: 'draw_slot_names',          # 4 x 23 letter sprites
    0x08CA: 'save_game_screen',
    0x0C90: 'load_game_screen',
    0x103B: 'new_game_init',
    0x1352: 'show_nag_screens',         # unregistered: pmadd.pcx / fgadd.pcx
    0x13EA: 'draw_about_art',
    0x1479: 'draw_gamemenu_bg',         # hcgmenu.a 150x98 at 0x43E4
    0x1508: 'draw_menu_arrow',          # hcarrow.a at [FA0E]
    0x1599: 'draw_slots_bg',
    0x1628: 'draw_about_small',
    0x16C4: 'flush_keys',
    0x16D3: 'order_info_slides',        # hcopt.pcx hcopt1.pcx hcopt2.pcx
    0x17BF: 'main_menu',                # title screen loop
    0x1ABB: 'highlight_menu_item',
    0x1B29: 'game_over_start',
    0x1BB0: 'game_over_anim',        # spells GAME OVER (8 sprites), then score roll-up + rank chart
    0x1C62: 'blit_intro_sprite',
    0x1CF3: 'update_hit_flash',
    0x1D4E: 'draw_hit_flash',
    0x1D8D: 'blit_hud_digit',
    0x1E20: 'show_score_digits',
    0x1F23: 'roll_score_up',
    0x2048: 'pick_enemy_level',
    0x2117: 'spawn_soldier',            # enemy 1: sub-machine gunner (sbmrl/sbmrr.hc)
    0x2176: 'soldier_load_sprites',
    0x21EE: 'soldier_animate',
    0x2276: 'soldier_move',
    0x2335: 'soldier_start_dying',
    0x2383: 'soldier_death_anim',
    0x23F7: 'soldier_hit_test',
    0x244E: 'blit_soldier',
    0x24FD: 'jet_load_sprites',         # enemy 4: jet shadow (jetshad2.a)
    0x251A: 'spawn_jet',
    0x2541: 'jet_update',
    0x25B6: 'jet_calc_pos',
    0x25D5: 'jet_draw',
    0x2618: 'bomb_load_sprites',        # enemy 5: falling bomb (bombfal.a)
    0x2635: 'spawn_bomb',
    0x26B4: 'bomb_update',
    0x271C: 'bomb_fall',
    0x2755: 'bomb_impact_setup',
    0x27A3: 'bomb_hit_test_player',
    0x27FE: 'bomb_explosion_anim',
    0x28A8: 'radio_load_sprites',       # enemy 3: radio operator (erad.a)
    0x28E9: 'spawn_radio',
    0x2960: 'radio_animate',
    0x2A43: 'radio_hit_mg',
    0x2A86: 'radio_hit_knife',
    0x2AC9: 'radio_hit_grenade',
    0x2B0C: 'radio_kill',
    0x2B56: 'radio_hit_head',
    0x2B97: 'radio_kill_head',
    0x2BE1: 'radio_hit_bazooka',
    0x2C14: 'radio_kill_bazooka',
    0x2C64: 'blit_radio',
    0x2CEA: 'jeep_load_sprites',        # enemy 2: jeep (jeepr/jeepl.hc)
    0x2D76: 'spawn_jeep',
    0x2E4B: 'jeep_gunner_animate',
    0x2EF1: 'jeep_gunner_shoot',
    0x2FB8: 'jeep_draw',
    0x30AA: 'jeep_hit_mg',
    0x30FE: 'jeep_hit_knife',
    0x314F: 'jeep_hit_driver',
    0x3192: 'jeep_kill',
    0x3209: 'jeep_gunner_kill',
    0x3255: 'jeep_driver_kill',
    0x329B: 'mg_fire',
    0x32F2: 'jeep_calc_clip',
    0x335F: 'jeep_move',
    0x3407: 'jeep_calc_screen_pos',
    0x342D: 'jeep_hit_player_test',
    0x34A3: 'blit_jeep_clipped',
    0x3561: 'blit_jeep_part',
    0x35FE: 'blit_gunner',
    0x3687: 'init_player',
    0x36BF: 'player_hit',
    0x3717: 'player_hit2',
    0x375C: 'bomb_fall_player_test',
    0x3791: 'bomb_hit_player',
    0x37D8: 'player_dies',
    0x384F: 'player_select_sprite',
    0x3884: 'player_sprite_by_pos',
    0x390A: 'blit50_to_backbuf',
    0x3993: 'blit_60_to_backbuf',
    0x3A23: 'blit50_to_vga',
    0x3AAC: 'blit85_to_backbuf',
    0x3BC5: 'blit50_cliprows',
    0x3C82: 'draw_kill_counter',
    0x3CF6: 'draw_score',
    0x3DA9: 'blit_hud_small_digit',
    0x3E32: 'draw_lives_icons',
    0x3EE8: 'blit50_to_backbuf2',
    0x3F71: 'radio_call_airstrike',
    0x40BB: 'radio_walk',
    0x40F6: 'radio_calc_pos',
    0x4117: 'enemy_kill_soldier',
    0x4172: 'enemy_kill_soldier_head',
    0x41CA: 'enemy_kill_soldier_bazooka',
    0x4230: 'check_weapon_unlock',      # kills 10/20/30
    0x427C: 'check_resupply',
    0x4291: 'blit_radio_clip',
    0x4366: 'radio_call_anim',
    0x4423: 'snd_mslexp', 0x443F: 'snd_endcnt', 0x445B: 'snd_goverend', 0x4477: 'snd_chpblade', 0x4493: 'snd_chponway', 0x44AF: 'snd_sbmrwarn',
    0x44CB: 'snd_hcopt_play',
    0x44E7: 'snd_play_7',
    0x44FC: 'snd_hcopt_play2',
    0x4511: 'snd_sbyell_play',
    0x452D: 'snd_load_airsprt',
    0x4558: 'snd_menu_beep',
    0x4578: 'snd_load_roger',
    0x45A3: 'snd_play_airsprt',
    0x45CE: 'snd_stop_sample',
    0x45E1: 'snd_play_roger',
    0x460C: 'snd_load_chpblade',
    0x4637: 'snd_load_bombfal1',
    0x4662: 'snd_load_chponway',
    0x468D: 'snd_load_bombexp',
    0x46B8: 'snd_load_bzkfire',
    0x46E3: 'snd_load_sbmrwarn',
    0x470E: 'snd_load_sbyell',
    0x472A: 'snd_snd3_0',
    0x4746: 'snd_snd3_?',
    0x4762: 'snd_snd3_1',
    0x477E: 'snd_snd3_2',
    0x479A: 'snd_snd3_3',
    0x47BE: 'snd_snd3_4',
    0x47E2: 'snd_snd3_5',
    0x47FE: 'snd_jmgun',
    0x4818: 'snd_sbmrfoot',
    0x4832: 'snd_sbmrfoot_play',
    0x4845: 'snd_gover2',
    0x485F: 'player_walk_left',
    0x4879: 'player_walk_right',
    0x4894: 'player_calc_offset',
    0x48B5: 'blit_player',
    0x4951: 'blit_player_clipped',
    0x4A0E: 'aim_left',
    0x4A2F: 'aim_right',
    0x4A50: 'knife_left',
    0x4A6A: 'knife_right',
    0x4A85: 'knife_calc_pos',
    0x4AA6: 'enemy_knife_calc_pos',
    0x4AC7: 'enemy_start_airstrike',
    0x4B94: 'enemy_decide_move',
    0x4C7F: 'player_stand',
    0x4D32: 'player_duck',
    0x4D81: 'radio_hit_knife',
    0x4DBB: 'player_hit_by_mg',
    0x4E03: 'player_hit_by_jet',
    0x4E59: 'player_hit_by_bomb',
    0x4EB4: 'player_hit_by_radio',
    0x4F0F: 'player_hit_by_jeep',
    0x4F71: 'player_duck_hit',
    0x4FBD: 'knife_throw_anim',
    0x5083: 'soldier_hit_knife',
    0x50CB: 'soldier_hit_grenade',
    0x5126: 'soldier_hit_mg',
    0x5188: 'soldier_hit_bazooka',
    0x51E3: 'enemy_knife_move',
    0x522D: 'enemy_choose_action',      # 0 knife, 1 mg, 2 grenade, 3 radio, 4 flare
    0x5420: 'player_fire_weapon',
    0x572C: 'enemy_respawn',
    0x576A: 'enemy_animate',
    0x57F5: 'enemy_knife_anim',
    0x58A1: 'enemy_grenade_anim',
    0x5936: 'enemy_radio_anim',
    0x5A49: 'enemy_flare_anim',
    0x5A90: 'blit_enemy_radio',
    0x5B4D: 'blit_enemy50',
    0x5BD6: 'player_death_anim',
    0x5C4B: 'blit_projectile50',
    0x5CD4: 'weapon_key_handler',
    0x5D98: 'blit150_to_backbuf',
    0x5E51: 'enemy_flare_setup',
    0x5E8E: 'enemy_bazooka_setup',
    0x5EDA: 'enemy_radio_setup',
    0x5F1D: 'enemy_explosion_anim',
    0x5FA5: 'knife_setup',
    0x5FF2: 'knife_anim',
    0x6082: 'mg_setup',
    0x60CF: 'grenade_setup',
    0x6122: 'grenade_anim',
    0x61C7: 'mg_bullet_anim',
    0x625E: 'bazooka_anim',
    0x6375: 'flare_anim',
    0x63C1: 'enemy_knife_anim2',
    0x640D: 'locate_cursor',   # set cursor from word [cursor]
    0x6425: 'print_asciz',     # DS:DX -> NUL string
    0x643E: 'putchar',         # DL
    0x6445: 'show_backbuffer',          # BACKBUF (0x4565) -> VGA A000 (rep movsd)
    0x6467: 'copy_bg_to_backbuf',       # SCRATCH (0x35c5) -> BACKBUF: start a clean frame
    0x6489: 'set_mode13h',
    0x6492: 'clear_vga',
    0x64AD: 'clear_backbuffer',
    0x64C8: 'set_text_mode',
    0x64D0: 'cls',
    0x64E7: 'loadfile',        # DX=name, SI=seek, DI=dest
    0x651F: 'set_palette',
    0x656F: 'vga_palette_enable',
    0x657A: 'pcx_to_scratch',           # decode PCX at DATA:0 into SCRATCH
    0x65C3: 'pcx_to_vga',
    0x660C: 'wait_vretrace',
    0x661E: 'read_input',
    0x663C: 'delay',           # DL = loops
    0x6654: 'random_bx',
    0x6674: 'scroll_v',               # scroll_flags & 7: 0 = up 2 rows, 4 = down 2 rows
    0x66C5: 'scroll_h_UNUSED',         # never called: scroll_flags & 15, 0 = left 2 rows / 8 = right
    0x6716: 'scroll_h_small',
    0x6767: 'flash_white',
    0x6787: 'demo_enemy_walk',
    0x683B: 'skip_locked_weapon',       # weapon 2/3/4 need 10/20/30 kills, else fall back to 5
    0x688C: 'timer_tick',           # runs on every STK timer tick: world update + demo AI,
}

# ---- far data segments (image-relative paragraph values as used by code) ----
SEGS = {
    0x0BAE: 'DATA',      # main data: strings F800+, vars FA05+, scratch file buffer at 0
    0x1B6C: 'WORLD',     # far array seg: game state vars at F4ED+
    0x2AE2: 'SPR',       # far array seg: sprite tables + demo/AI vars at AD3E+
    0x35C5: 'SCRATCH',   # 64000-byte buffer (PCX decode target / work)
    0x4565: 'BACKBUF',   # 64000-byte back buffer
    0x5505: 'SND1', 0x638D: 'SND2', 0x7360: 'SND3', 0x7CE0: 'SND4',
    0xA000: 'VGA', 0x0040: 'BIOS',
}

# ---- variables: (seg, off) -> name ----
VARS = {}
STRS = {}   # (seg, off) -> string constant


# ---- main data segment variables (0x0BAE) ----
VARS.update({
    (0x0BAE, 0xFA05): 'save_slot',        # selected slot 0..3
    (0x0BAE, 0xFA07): 'name_cursor_col',  # 0..22
    (0x0BAE, 0xFA09): 'name_cursor_row_base',
    (0x0BAE, 0xFA0B): 'cursor_colour',
    (0x0BAE, 0xFA0C): 'arrow_sprite_off',
    (0x0BAE, 0xFA0E): 'arrow_pos',
    (0x0BAE, 0xFA0F): 'FA0F',
    (0x0BAE, 0xFA10): 'quit_flag',
    (0x0BAE, 0xFA12): 'pause_flag',
    (0x0BAE, 0xFA14): 'demo_flag',        # 1 = game, 0 = demo
    (0x0BAE, 0xFA16): 'menu_sel',
    (0x0BAE, 0xFA18): 'anim_base',
    (0x0BAE, 0xFA1A): 'FA1A',
    (0x0BAE, 0xFA1C): 'explosion_flag',
    (0x0BAE, 0xFA1E): 'explosion_flag2',
    (0x0BAE, 0xFA20): 'explosion_byte',
    (0x0BAE, 0xFA21): 'hit_anim_flag',
    (0x0BAE, 0xFA23): 'hit_anim_base',
    (0x0BAE, 0xFA25): 'hit_anim_pos',
    (0x0BAE, 0xFA27): 'hit_anim_speed',
    (0x0BAE, 0xFA29): 'hit_anim_speed2',
    (0x0BAE, 0xFA2B): 'hit_anim_speed3',
    (0x0BAE, 0xFA2D): 'enemy_hit_flag',
    (0x0BAE, 0xFA2F): 'enemy_hit_base',
    (0x0BAE, 0xFA31): 'enemy_hit_pos',
    (0x0BAE, 0xFA33): 'enemy_hit_speed',
    (0x0BAE, 0xFA35): 'enemy_hit_speed2',
    (0x0BAE, 0xFA37): 'enemy_hit_speed3',
    (0x0BAE, 0xFA39): 'death_anim_flag',
    (0x0BAE, 0xFA3B): 'death_anim_base',
    (0x0BAE, 0xFA3D): 'death_anim_pos',
    (0x0BAE, 0xFA3F): 'death_anim_speed',
    (0x0BAE, 0xFA41): 'death_anim_speed2',
    (0x0BAE, 0xFA43): 'death_anim_speed3',
    (0x0BAE, 0xFA45): 'scroll_flags',
    (0x0BAE, 0xFA47): 'scroll_down_cnt',
    (0x0BAE, 0xFA49): 'scroll_h_cnt',
    (0x0BAE, 0xFA4B): 'scroll_up_cnt',
    (0x0BAE, 0xFA4D): 'level',
    (0x0BAE, 0xFA4F): 'kills',
    (0x0BAE, 0xFA51): 'score_anim_cnt',
    (0x0BAE, 0xFA53): 'score',
    (0x0BAE, 0xFA55): 'key_ctrl',         # BIOS 40:17 & 4
    (0x0BAE, 0xFA56): 'key_alt',          # BIOS 40:17 & 8
    (0x0BAE, 0xFA57): 'game_mode',        # 0 play, 1 score roll, 2 rank, 3 demo
    (0x0BAE, 0xFA59): 'cursor_pos',       # row<<8|col
    (0x0BAE, 0xFA5B): 'last_timer',
    (0x0BAE, 0xFA5D): 'saved_bp',
    (0x0BAE, 0xFA5F): 'demo_key',
    (0x0BAE, 0xFA60): 'volume',
    (0x0BAE, 0xFAE0): 'registered',
    (0x0BAE, 0xFABD): 'digit_x', (0x0BAE, 0xFABF): 'digit_frame',
    (0x0BAE, 0xFAC1): 'score_speed',
    (0x0BAE, 0xFAC3): 'flash_pos',
    (0x0BAE, 0xFAC5): 'digit_ones_x', (0x0BAE, 0xFAC7): 'digit_tens_x', (0x0BAE, 0xFAC9): 'digit_hund_x',
    (0x0BAE, 0xFACB): 'digit_hund', (0x0BAE, 0xFACD): 'digit_tens', (0x0BAE, 0xFACF): 'digit_ones',
    (0x0BAE, 0xFA61): 'letter_off',         # 26 words: offset of A..Z glyph inside alphabet buffer (F230)
    (0x0BAE, 0xFA95): 'small_digit_off',    # 10 words: offsets of digits 0..9 in snum.hc
    (0x0BAE, 0xFAA9): 'digit_off',          # 10 words: offsets of digits 0..9 in num.hc
    (0x0BAE, 0xF9EE): 'name_buf',           # 23 bytes: name being edited
    (0x0BAE, 0xF978): 'letter_scancodes',   # 26 bytes: A..Z keyboard scan codes
    (0x0BAE, 0xF992): 'slot_names',       # 4 x STRING*23
    (0x0BAE, 0xF230): 'filebuf',           # 0xF230: file load scratch (hcbg5.pcx / snum.hc / hca-z.a)
    (0x0BAE, 0xFAD1): 'reg_file_name', (0x0BAE, 0xFADB): 'reg_buffer',
    (0x0BAE, 0xFBCC): 'reg_input', (0x0BAE, 0xFBD3): 'reg_code',
    (0x0BAE, 0xA410): 'sprite_buffer',
})
# sprite/player segment (0x2AE2)
VARS.update({
    (0x2AE2, 0xAE10): 'player_x', (0x2AE2, 0xAE12): 'knife_height',
    (0x2AE2, 0xAE14): 'player_screen_off', (0x2AE2, 0xAE16): 'current_weapon',
    (0x2AE2, 0xAE18): 'busy', (0x2AE2, 0xAE1C): 'standing', (0x2AE2, 0xAE1E): 'dead',
    (0x2AE2, 0xAE0C): 'player_sprite', (0x2AE2, 0xAE0E): 'player_sprite2',
    (0x2AE2, 0xAE04): 'anim_speed', (0x2AE2, 0xAE06): 'anim_speed2', (0x2AE2, 0xAE08): 'anim_speed3', (0x2AE2, 0xAE0A): 'anim_speed4',
    (0x2AE2, 0xAE00): 'knife_x', (0x2AE2, 0xAE02): 'knife_row',
    (0x2AE2, 0xADFE): 'knife_screen_x', (0x2AE2, 0xADFC): 'ADFC', (0x2AE2, 0xADFA): 'ADFA',
    (0x2AE2, 0xADAC): 'knife_dir', (0x2AE2, 0xADAE): 'knife_timer',
    (0x2AE2, 0xADB0): 'mg_bullet_x', (0x2AE2, 0xADB2): 'AD_B2', (0x2AE2, 0xADB6): 'scroll_state',
    (0x2AE2, 0xADB8): 'bomb_pos', (0x2AE2, 0xADBA): 'bomb_state', (0x2AE2, 0xADBC): 'clip_rows',
    (0x2AE2, 0xADBE): 'ADBE', (0x2AE2, 0xADC0): 'ADC0', (0x2AE2, 0xADC2): 'ADC2',
    (0x2AE2, 0xADC4): 'ADC4', (0x2AE2, 0xADC6): 'ADC6', (0x2AE2, 0xADC8): 'ADC8',
    (0x2AE2, 0xADCC): 'knife_x_L', (0x2AE2, 0xADCE): 'ADCE',
    (0x2AE2, 0xADD0): 'ADD0', (0x2AE2, 0xADD2): 'grenade_pos', (0x2AE2, 0xADD4): 'ADD4', (0x2AE2, 0xADD6): 'ADD6',
    (0x2AE2, 0xADD8): 'ADD8', (0x2AE2, 0xADDA): 'ADDA', (0x2AE2, 0xADDC): 'knife_x_R',
    (0x2AE2, 0xADDE): 'ADDE', (0x2AE2, 0xADE0): 'ADE0', (0x2AE2, 0xADE2): 'ADE2', (0x2AE2, 0xADE4): 'ADE4',
    (0x2AE2, 0xADE6): 'ADE6', (0x2AE2, 0xADE8): 'ADE8', (0x2AE2, 0xADEA): 'ADEA', (0x2AE2, 0xADEC): 'weapon_sprite', (0x2AE2, 0xADEE): 'weapon_ammo',
    (0x2AE2, 0xADF0): 'lives', (0x2AE2, 0xADF2): 'AD_F2', (0x2AE2, 0xADF6): 'AD_F6', (0x2AE2, 0xADF8): 'AD_F8',
    (0x2AE2, 0xAE20): 'weapon1_state', (0x2AE2, 0xAE22): 'weapon2_state', (0x2AE2, 0xAE24): 'weapon3_state',
    (0x2AE2, 0xAE26): 'weapon4_state', (0x2AE2, 0xAE28): 'weapon5_state', (0x2AE2, 0xAE2A): 'AE2A',
    (0x2AE2, 0xAE2C): 'AE2C',
    (0x2AE2, 0xAD3E): 'demo_phase', (0x2AE2, 0xAD40): 'demo_phase_cnt', (0x2AE2, 0xAD42): 'demo_key2',
    (0x2AE2, 0xAD44): 'demo_timer', (0x2AE2, 0xAD46): 'demo_walk_cnt',
    (0x2AE2, 0xADA8): 'save_table_spr',   # 0x44 words saved
    (0x2AE2, 0x8728): 'sprite_file_buf',  # WORLD mirror name; (actually in WORLD seg)
    (0x2AE2, 0xA7F8): 'A7F8_table',
})
# world segment (0x1B6C)
VARS.update({
    (0x1B6C, 0x8728): 'sprite_file_buf',
    (0x1B6C, 0xF4ED): 'enemy_level',
    (0x1B6C, 0xF646): 'enemy_x', (0x1B6C, 0xF648): 'enemy_row', (0x1B6C, 0xF64A): 'enemy_screen_off',
    (0x1B6C, 0xF64C): 'enemy_move_timer', (0x1B6C, 0xF64E): 'enemy_dir',
    (0x1B6C, 0xF688): 'enemy_active', (0x1B6C, 0xF68A): 'enemy_anim_cnt', (0x1B6C, 0xF68C): 'input_flags',
    (0x1B6C, 0xF68E): 'enemy_think_timer',
    (0x1B6C, 0xF690): 'kills_this_round',
    (0x1B6C, 0xF66A): 'enemy_action_busy', (0x1B6C, 0xF66C): 'enemy_action',
    (0x1B6C, 0xF66E): 'ea_speed', (0x1B6C, 0xF670): 'ea_speed2', (0x1B6C, 0xF672): 'ea_speed3', (0x1B6C, 0xF674): 'ea_speed4',
    (0x1B6C, 0xF666): 'ea_sprite', (0x1B6C, 0xF668): 'ea_sprite2',
    (0x1B6C, 0xF650): 'enemy_proj_x', (0x1B6C, 0xF652): 'enemy_proj_row', (0x1B6C, 0xF654): 'enemy_proj_off',
    (0x1B6C, 0xF63E): 'enemy_grenade_x', (0x1B6C, 0xF63A): 'enemy_grenade_t',
    (0x1B6C, 0xF636): 'radio_x', (0x1B6C, 0xF638): 'radio_busy', (0x1B6C, 0xF642): 'radio_timer', (0x1B6C, 0xF644): 'radio_dir',
    (0x1B6C, 0xF62E): 'flare_pos', (0x1B6C, 0xF632): 'flare_done',
    (0x1B6C, 0xF628): 'enemy_bomb_x', (0x1B6C, 0xF62C): 'enemy_bomb_state',
    (0x1B6C, 0xF61C): 'eb_anim_speed', (0x1B6C, 0xF61E): 'eb_anim_speed2', (0x1B6C, 0xF620): 'eb_anim_speed3', (0x1B6C, 0xF622): 'eb_anim_speed4',
    (0x1B6C, 0xF624): 'eb_sprite', (0x1B6C, 0xF626): 'eb_sprite2',
    (0x1B6C, 0xF634): 'F634',
    (0x1B6C, 0xF5F5): 'jeep_x_byte', (0x1B6C, 0xF5BD): 'jeep_dir', (0x1B6C, 0xF5BF): 'gunner_dead', (0x1B6C, 0xF5C1): 'gunner_busy',
    (0x1B6C, 0xF5EB): 'jeep_active', (0x1B6C, 0xF5ED): 'jeep_anim_cnt', (0x1B6C, 0xF5EF): 'jeep_x', (0x1B6C, 0xF5F1): 'jeep_row', (0x1B6C, 0xF5F3): 'jeep_screen_off', (0x1B6C, 0xF5CF): 'jeep_draw_off',
    (0x1B6C, 0xF59F): 'soldier_active', (0x1B6C, 0xF59D): 'soldier_anim_cnt', (0x1B6C, 0xF591): 'intro_step', (0x1B6C, 0xF593): 'intro_timer', (0x1B6C, 0xF595): 'intro_speed',
    (0x1B6C, 0xF58D): 'intro_frame', (0x1B6C, 0xF58F): 'intro_pos', (0x1B6C, 0xF5A3): 'soldier_pos',
    (0x1B6C, 0xF531): 'radio_lives', (0x1B6C, 0xF539): 'radio_dead', (0x1B6C, 0xF537): 'radio_x_pos',
    (0x1B6C, 0xF583): 'jet_active', (0x1B6C, 0xF57B): 'bomb_active', (0x1B6C, 0xF577): 'bomb_x_pos', (0x1B6C, 0xF57D): 'bomb_exploding',
    (0x1B6C, 0xF74A): 'hist_idx', (0x1B6C, 0xF74C): 'x_history',
})

# ---- STK entry points (segment 0x6f4 etc.) ----
STK = {
    (0x6f4, 0xf90): 'dwsInit',
    (0x6f4, 0x1086): 'dwsCheckHardware',
    (0x6f4, 0x0518): 'dwsAutoDetect',
    (0x6f4, 0x08f4): 'dwsdSetVolume',      # word arg (0..255)
    (0x6f4, 0x0da0): 'dwsdPlaySample',    # far ptr to play record; returns voice handle
    (0x6f4, 0x0eac): 'dwsdStopSample',    # far ptr to play record
    (0x866, 0x009c): 'stkTimerInit',      # word arg 2
    (0x866, 0x0123): 'stkTimerRead',      # returns DX:AX 32-bit tick count
}
