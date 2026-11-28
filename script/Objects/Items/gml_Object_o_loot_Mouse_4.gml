if (!in_focus || keyboard_check(vk_shift))
    exit;

if (instance_exists(o_floor_target) && instance_exists(o_player))
{
    if (!ds_list_empty(o_player.lock_turn) || !ds_list_empty(o_player.lock_items))
        exit;
    
    if (o_floor_target.can_move)
    {
        var _loot_count = 0;
        
        with (o_loot)
        {
            target_id = -4;
            
            if (in_focus)
                _loot_count++;
        }
        
        if (_loot_count == 1)
            loot_target = id;
        
        target_id = id;
        path = scr_get_path_mp(target_id);
        
        if (scr_tile_distance(5376, target_id) > 1)
        {
            if (path > 0)
            {
                with (o_player)
                    context_target_id = other.id;
                
                scr_player_move(path_get_x(path, 1), path_get_y(path, 1));
            }
        }
        else
        {
            event_user(5);
            
            if (path > 0 && path_exists(path))
                path_delete(path);
            
            with (o_player)
                scr_stop_player();
        }
        
        if (scr_isInFog(mouse_x, mouse_y, false))
        {
            target_id = -4;
            
            with (o_player)
                context_target_id = -4;
        }
    }
}
