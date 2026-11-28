function scr_enemy_range_tile_can_search(arg0 = id)
{
    with (arg0)
    {
        if (!object_is(object_index, 3804))
            continue;
        
        if (!is_shoot)
        {
            if (!scr_enemy_range_tile_can_use_skill(id))
                continue;
        }
        
        if (!is_player(target))
            continue;
        
        if (scr_tile_distance_math(id, target) > (VSN * global.range_tile_search_vsn_factor))
            continue;
        
        if (scr_enemy_vision_check(target, id))
            continue;
        
        return true;
    }
    
    return false;
}
