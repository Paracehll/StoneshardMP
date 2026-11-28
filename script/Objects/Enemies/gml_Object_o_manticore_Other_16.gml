if (!instance_exists(o_dialogue) && scr_quest_get_progress("questManticore", "questManticore_KillManticore") != 1)
    scr_npc_manticore_start_dialogue_on_death();
else if (!instance_exists(o_dialogue) && scr_quest_get_progress("questManticore", "questManticore_KillManticore") == 1)
    event_inherited();
