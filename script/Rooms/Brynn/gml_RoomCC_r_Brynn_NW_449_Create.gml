target_tag = "S1";
npc_sprite = 14113;
alarm_speech_count = 63;
alarm_speech_count_repeat = 326;
animation_speech_key = "npc_elf_banter_brynn";

if (scr_atr("raceKey") == "Elf")
    animation_speech_key = "npc_elf_banter_brynn_tr";

ds_list_add(work_sound_list, 306, 587);
