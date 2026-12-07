if (!is_execute)
{
    if (instance_exists(owner))
    {
        is_execute = true;
        var _target = target;
        var _array = [];
        
        with (o_manticorecavepart13)
        {
            var _tile = scr_tile_around_target(_target);
            
            if (array_length(_tile))
                array_push(_array, id);
        }
        
        var _sort = function(arg0, arg1)
        {
            return scr_tile_distance(arg0, target) - scr_tile_distance(arg1, target);
        };
        
        var _length = array_length(_array);
        
        if (_length > 1)
            array_sort(_array, _sort);
        
        var _skeleton_count = 0;
        var _max_skeleton = 2;
        
        for (var i = 0; i < _length; i++)
        {
            var _cave_part = _array[i];
            var _tile = scr_tile_around_target(_cave_part);
            
            if (array_length(_tile))
            {
                xx = scr_round_cell(_cave_part.x + _tile[0]);
                yy = scr_round_cell(_cave_part.y + _tile[1]);
                
                with (scr_enemy_summon(xx + 13, yy + 13, 3222, 939, owner, 1, true))
                {
                    _skeleton_count++;
                    depth -= 10;
                    scr_collision_add_enemy(o_controller.newgrid, x div 26, y div 26);
                    grid_x = x div 26;
                    grid_y = y div 26;
                    visible = is_visible(id);
                }
            }
            
            if (_skeleton_count == _max_skeleton)
                break;
        }
    }
}
