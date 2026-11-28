if (!scr_dialogue_complete("leifQuarrelSverk00") && instance_exists(o_npc_leif))
    scr_random_speech("npc_merc_intro", -4, id);

event_inherited();
scr_npc_lines_verren_caravan_hiring_leif_merc_turn();
