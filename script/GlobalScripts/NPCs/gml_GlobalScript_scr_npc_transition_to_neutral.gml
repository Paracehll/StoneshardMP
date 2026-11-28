function scr_npc_transition_to_neutral(arg0 = false)
{
    if (state == "transition" || state == "jailed" || is_neutral)
        exit;
    
    is_neutral = true;
    target = -4;
    
    if (arg0)
    {
        scr_villagePanicOff();
        
        with (o_NPC)
        {
            event_user(7);
            is_player_enemy = false;
            scr_delete_from_enemy_list("Player");
        }
    }
    else
    {
        event_user(7);
        is_player_enemy = false;
    }
    
    scr_stateIdle();
    scr_update_FSM_NPC();
    
    if (default_sprite != -4)
        scr_npc_change_sprite_idle(default_sprite);
    
    scr_delete_from_enemy_list("Player");
}
