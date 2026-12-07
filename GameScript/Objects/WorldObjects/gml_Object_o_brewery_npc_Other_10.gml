if (agroCD)
    agroCD--;

if (scr_dialogue_complete("__brewery_route_ruined"))
{
    if (is_neutral && scr_enemy_vision_check(5376))
    {
        scr_npc_transition_to_enemy(false);
        scr_stateAttackAbs(true);
    }
}
else if (!scr_dialogue_complete("questBreweryKromm04") && !agroCD)
{
    if (scr_tile_distance(id, 5376) < (VSN + 5) && is_neutral)
    {
        is_player_suspect = true;
        
        if (state != "move_to_player")
        {
            state = "idle";
            scr_update_FSM_NPC();
            state = "move_to_player";
        }
    }
}
else if (state == "move_to_player" || state == "idle")
{
    if (!last_attacker)
    {
        state = "move_to_work";
        exit;
    }
}

event_inherited();
