if (instance_exists(owner))
{
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            if (i == 0 && j == 0)
                continue;
            
            var _cell_is_lock = false;
            var xx = scr_round_cell(owner.xx) + (i * 26);
            var yy = scr_round_cell(owner.yy) + (j * 26);
            var _tile_instance = scr_tile_get_instance(xx, yy, 0, 0);
            
            if (scr_pat_prototype(xx, yy))
                _cell_is_lock = true;
            
            if (_tile_instance == owner.id || instance_is(_tile_instance, 9436))
                _tile_instance = -4;
            
            if (!_cell_is_lock || !_tile_instance)
            {
                if (!_tile_instance || !object_is_ancestor(_tile_instance.object_index, o_unit))
                {
                    with (instance_create_depth(xx, yy, 0, o_intransigence_mark))
                    {
                        owner = other.owner;
                        name = other.name;
                        dir = point_direction(x + 13, y + 13, scr_round_cell(mouse_x) + 13, scr_round_cell(mouse_y) + 13);
                        
                        if (other.duration == 0)
                            duration = 1;
                    }
                }
            }
        }
    }
}
