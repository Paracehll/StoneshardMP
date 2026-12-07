if (global.Upspeed)
{
    var _cutscene = scr_is_cutscene(true);
    
    with (o_enemy)
    {
        scr_stateEntranceRewind();
        
        if (is_o_NPC_ancestor)
        {
            if (new_room_turns > 0)
            {
                scr_unitTurnEvents(_cutscene);
                scr_states_duration_dec(id, true);
                new_room_turns--;
            }
        }
        else
        {
            scr_unitTurnEvents(_cutscene);
            scr_states_duration_dec(id, true);
        }
    }
    
    with (c_tile_mark)
        event_user(0);
    
    turnsToEnd--;
}

if (!instance_exists(o_stressTester))
{
    with (o_black_overlay)
        event_perform(ev_other, ev_room_start);
}
