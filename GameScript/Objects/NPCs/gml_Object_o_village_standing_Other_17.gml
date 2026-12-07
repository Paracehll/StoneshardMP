with (animation_object)
    instance_destroy();

if (is_sleeping)
{
    var _sleep = scr_instance_exists_in_list(5925);
    
    if (_sleep)
    {
        is_sleeping = false;
        
        with (_sleep)
            instance_destroy();
        
        audio_stop_sound(work_sound);
        depth_add = 18;
        var _globalData = scr_npc_get_global_data(id_name, village_xy[0], village_xy[1]);
        
        if (_globalData != -4)
        {
            if (myfloor_counter == scr_npc_get_global_info("current_floor", _globalData) && array_length(target_array) > 0)
            {
                var change_object = target_array[3];
                
                if (sleep_target != -4)
                    change_object = sleep_target;
                
                if (instance_exists(change_object))
                {
                    scr_npc_change_sprite_idle();
                    var _x = change_object.x + 13;
                    var _y = change_object.y + 13;
                    
                    if (!scr_pat_prototype(_x, _y, 0, 0))
                    {
                        scr_change_coordinat(_x, _y);
                    }
                    else
                    {
                        var _arr = scr_free_tile_array(_x, _y, 1, 0);
                        
                        if (is_array(_arr))
                            scr_change_coordinat(_x + _arr[0], _y + _arr[1]);
                    }
                    
                    scr_collision_add_enemy(o_controller.newgrid, change_object.start_x / 26, change_object.start_y / 26);
                }
            }
        }
    }
}
