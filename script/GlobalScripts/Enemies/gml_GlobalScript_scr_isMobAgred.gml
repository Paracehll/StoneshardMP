function scr_isMobAgred(arg0)
{
    var _result = false;
    
    with (arg0)
    {
        if (isFakeMob)
            continue;
        
        _result = state == "attack" || (state == "threat" && is_player(target)) || (is_o_NPC_ancestor && is_player_enemy && state != "KO");
        
        if (!_result && instance_exists(o_player))
        {
            var _dist = scr_tile_distance(o_player.id, id);
            
            if (_dist > (o_player.VSN + 1))
            {
            }
            else
            {
                if (state == "npc combat")
                {
                    if (scr_array_contains(combat_array, "Player"))
                        _result = true;
                }
                
                if (is_o_NPC_ancestor && state == "npc combat")
                {
                    if (instance_exists(target))
                    {
                        if (is_player(target))
                            _result = true;
                    }
                }
            }
        }
    }
    
    return _result;
}
