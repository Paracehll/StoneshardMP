if (instance_exists(o_player))
{
    var _x = scr_round_cell(mouse_x);
    var _y = scr_round_cell(mouse_y);
    
    if (scr_no_collision_not_instance_filter(o_player.x, o_player.y, _x, _y) && scr_tile_distance_xy(o_player.x, o_player.y, _x, _y) <= 1)
    {
        scr_animationCreate(_x + 13, _y + 13, 2054, -10);
        scr_animationCreate(_x + 13, _y + 13, 15014, -_y - 26);
        scr_skill_call_buff(2871, 5376);
        var _charge = max(20, parent.charge * 20);
        var _instance = scr_tile_get_instance(_x, _y, 0, 0);
        
        if (_instance)
        {
            with (_instance)
            {
                if (object_is_ancestor(_instance.object_index, o_unit))
                {
                    var _exist = false;
                    
                    with (scr_instance_exists_in_list(5912))
                    {
                        _exist = true;
                        duration -= ceil(0.5 * _charge);
                        
                        if (duration <= 0)
                            instance_destroy();
                    }
                    
                    if (!_exist)
                    {
                        if (!is_player())
                            _charge++;
                        
                        scr_effect_create(5933, _charge, id, id);
                    }
                }
            }
        }
        
        scr_put_out_the_fire_on_tile(_x, _y);
        
        with (parent)
        {
            charge = 0;
            ds_map_replace(data, "charge", charge);
            scr_inventory_change_item(dishes_object);
        }
        
        scr_allturn();
        
        with (o_floor_target)
            alarm[2] = 1;
    }
    else
    {
        audio_play_sound(snd_mouse_skill_denied, 3, 0);
    }
}

event_user(15);
