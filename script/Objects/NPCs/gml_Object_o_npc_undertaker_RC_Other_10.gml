var _state = state;

if (scr_npc_lines_black_tablet_is_ritual_stage() && state != "KO")
{
    var _is_ritual = false;
    
    with (o_npc_priest_RC)
    {
        if (scr_npc_get_global_info("ritual_active"))
            _is_ritual = true;
    }
    
    if (_is_ritual && instance_is(target, 3804))
        scr_random_speech("blackTabletRitualGrimms", -4, id);
}

event_inherited();

if (_state == "KO" && state != "KO")
{
    if (room == r_RoadsideCemetery_Chapel && !scr_quest_get_progress("BlackTablet", "BlackTablet_Free"))
    {
        scr_npc_change_animation(14902);
        avatar = 11905;
    }
}

if (state != "transition")
{
    var _is_tied = scr_quest_get_progress("BlackTablet", "BlackTablet_Free") <= 0;
    
    if (((HP <= 0 || _is_tied) && is_player(last_attacker)) || (is_player_enemy && !is_neutral))
    {
        var _is_ritual = false;
        
        with (o_npc_priest_RC)
            _is_ritual = scr_npc_get_global_info("ritual_active");
        
        if (!_is_ritual)
            scr_npc_lines_black_tablet_ruin_priest_route();
    }
    else if (scr_dialogue_complete("__blacktablet_priestattacked_flag"))
    {
        scr_npc_transition_to_enemy(true);
    }
}
