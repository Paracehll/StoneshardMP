if (scr_npc_get_global_info("ritual_active"))
{
    if (prayer_speech_cooldown <= 0)
        scr_random_speech("blackTabletRitualPrayer", -4, id);
    else
        prayer_speech_cooldown--;
}

event_inherited();

if (state != "transition")
{
    if ((HP <= 0 && is_player(last_attacker)) || (is_player_enemy && !is_neutral))
    {
        var _is_ritual = scr_npc_get_global_info("ritual_active");
        
        if (!_is_ritual)
            scr_npc_lines_black_tablet_ruin_priest_route();
    }
    else if (scr_dialogue_complete("__blacktablet_priestattacked_flag"))
    {
        scr_npc_transition_to_enemy(true);
    }
}
