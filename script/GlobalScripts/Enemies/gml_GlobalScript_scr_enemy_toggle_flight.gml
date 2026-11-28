function scr_enemy_toggle_flight(arg0)
{
    if (flying_sprite == -1)
        return 0;
    
    var _prev_sprite = sprite_index;
    var _new_sprite = default_sprite;
    
    if (arg0)
    {
        if (fly_buff != -4 && !scr_instance_exists_in_list(fly_buff))
            return 0;
        
        if (!scr_instance_exists_in_list(5926) && !scr_instance_exists_in_list(9611) && !scr_instance_exists_in_list(5953) && !scr_instance_exists_in_list(5918) && !scr_instance_exists_in_list(5922))
        {
            var _rhand = ds_map_find_value(Body_Parts_map, "rhand");
            var _lhand = ds_map_find_value(Body_Parts_map, "lhand");
            
            if (_rhand > 50 && _lhand > 50)
            {
                _new_sprite = flying_sprite;
                
                if (sprite_exists(flying_sprite_start))
                    _new_sprite = flying_sprite_start;
            }
            else
            {
                arg0 = false;
            }
        }
        else
        {
            arg0 = false;
        }
    }
    else if (is_flying && sprite_exists(flying_sprite_end))
    {
        _new_sprite = flying_sprite_end;
        
        if (sprite_exists(flying_sprite_start))
        {
            if (sprite_index == flying_sprite_start)
                _new_sprite = default_sprite;
        }
        
        image_index = 0;
    }
    
    sprite_index = _new_sprite;
    spr = _new_sprite;
    is_flying = arg0;
    
    if (sprite_index != _prev_sprite)
        scr_set_hl();
}
