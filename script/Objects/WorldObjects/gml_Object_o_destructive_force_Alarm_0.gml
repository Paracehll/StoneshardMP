if (instance_exists(owner) && instance_exists(target))
{
    if (scr_tile_distance(owner, target) == 1)
    {
        xx = target.x;
        yy = target.y;
    }
    else
    {
        var _array = scr_tile_around_target(owner, 1, 1, false);
        
        if (array_length(_array))
        {
            xx = (owner.grid_x * 26) + _array[0];
            yy = (owner.grid_y * 26) + _array[1];
        }
    }
    
    with (owner)
    {
        is_cast_spell = true;
        scr_skill_set_animation(3024, "ForceStart", 1, 0);
        scr_audio_play_at(2158);
    }
    
    with (instance_create_depth(scr_round_cell(xx), scr_round_cell(yy), 0, o_destructive_force_mark))
    {
        owner = other.owner;
        
        if (!instance_exists(other.target))
            position_check = true;
        
        dir = point_direction(x + 13, y + 13, scr_round_cell(mouse_x) + 13, scr_round_cell(mouse_y) + 13);
    }
}

event_inherited();
