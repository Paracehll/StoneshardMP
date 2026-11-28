function scr_enemy_create(arg0, arg1, arg2, arg3 = true, arg4 = true)
{
    if (!object_exists(arg2))
    {
        __show_debug_message("ENEMY CREATE ERROR! " + string(arg2));
        return -4;
    }
    
    var _gridX = arg0 div 26;
    var _gridY = arg1 div 26;
    
    if (!arg3 || (!scr_check_collision_not_enemy_around(arg0, arg1) && !scr_tile_mark_get_instance(_gridX, _gridY) && astar_get_cell(o_controller.newgrid, _gridX, _gridY) != -1))
    {
        with (instance_create_depth(arg0, arg1, 0, arg2))
        {
            with (o_player)
                ds_list_add(enemylist, other.id);
            
            ds_grid_set(o_controller.posgrid, _gridX, _gridY, id);
            
            if (arg4)
                event_user(5);
            
            return id;
        }
    }
    
    return -4;
}

function scr_enemy_choose_sprite(arg0)
{
    with (object_index)
    {
        if (point_distance(x, y, other.x, other.y) <= 260)
        {
            if (id != other.id)
            {
                var _ind = -1;
                
                for (var i = 0; i < array_length(arg0); i++)
                {
                    if (arg0[i] == sprite_index)
                    {
                        _ind = i;
                        break;
                    }
                }
                
                if (array_length(arg0) > 1 && _ind >= 0)
                    array_delete(arg0, _ind, 1);
            }
        }
    }
    
    arg0 = array_shuffle(arg0);
    sprite_index = arg0[0];
}
