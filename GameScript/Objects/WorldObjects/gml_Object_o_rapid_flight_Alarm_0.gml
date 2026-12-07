if (instance_exists(owner) && instance_exists(target))
{
    turn_count = scr_tile_distance(owner, target);
    xx = scr_round_cell(owner.x);
    yy = scr_round_cell(owner.y);
    var _turn = 0;
    
    if (!is_player(owner))
    {
        if (scr_pat_prototype(target.x, target.y))
            _turn = 1;
    }
    
    if (turn_count > _turn && ds_list_empty(owner.lock_turn))
    {
        with (owner)
        {
            scr_movementDust(choose(15493, 6982));
            
            if (!scr_one_path_move(other.target, true, id))
                instance_destroy(other.id);
        }
        
        alarm[0] = 4;
    }
    else
    {
        with (owner)
        {
            scr_temp_incr_atr("EVS", 25, 1, id, id);
            
            if (object_index == o_harpy)
            {
                if (ds_map_find_value(Body_Parts_map, "rhand") > 50 && ds_map_find_value(Body_Parts_map, "lhand") > 50)
                    scr_set_kd("Rapid_Flight", "KD", 0);
            }
        }
        
        event_inherited();
    }
}
else
{
    event_inherited();
}
