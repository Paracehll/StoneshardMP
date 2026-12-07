function scr_enemy_count_player(arg0 = 1, arg1 = false, arg2 = false, arg3 = false, arg4 = true, arg5 = true)
{
    var _enemy_array = [];
    var _count = 0;
    
    with (o_enemy)
    {
        if (!is_neutral && is_player_enemy && (!arg5 || Tier > 0) && (!arg4 || visible) && scr_tile_distance_min(5376, id) <= arg0)
        {
            if (arg3)
            {
                if (state != "attack" && state != "npc combat" && state != "threat")
                    continue;
            }
            
            _count++;
            array_push(_enemy_array, id);
        }
    }
    
    if (arg1)
    {
        if (arg2)
        {
            array_sort(_enemy_array, function(arg0, arg1)
            {
                return scr_tile_distance(arg0, 5376) - scr_tile_distance(arg1, 5376);
            });
        }
        
        return _enemy_array;
    }
    else
    {
        return _count;
    }
}
