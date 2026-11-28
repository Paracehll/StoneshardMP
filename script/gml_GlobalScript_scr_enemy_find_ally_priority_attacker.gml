function scr_enemy_find_ally_priority_attacker(arg0 = id)
{
    with (arg0)
    {
        var _ally = -4;
        var _check_dist = 0;
        
        if (fsm_player_last_x != -4)
            _check_dist = scr_tile_distance_xy(grid_x * 26, grid_y * 26, fsm_player_last_x, fsm_player_last_y, true);
        
        with (o_enemy)
        {
            if (arg0 != id && faction_key == other.faction_key && state == "attack" && scr_enemy_vision_check(arg0, id, true) && scr_array_get_index(other.combat_array, subfaction_key) == -1)
            {
                var _ally_dist = 0;
                
                if (fsm_player_last_x != -4)
                    _ally_dist = scr_tile_distance_xy(grid_x * 26, grid_y * 26, fsm_player_last_x, fsm_player_last_y, true);
                
                if (_ally_dist > _check_dist)
                {
                    _ally = id;
                    _check_dist = _ally_dist;
                }
            }
        }
        
        return _ally;
    }
}
