event_inherited();

if (scr_npc_lines_brynn_hunt_is_quest_available() && !scr_dialogue_complete("__brynnBoarHunt_flag_failed"))
    sprite_index = s_doors_all_small;
else
    sprite_index = s_doors_all_note;
