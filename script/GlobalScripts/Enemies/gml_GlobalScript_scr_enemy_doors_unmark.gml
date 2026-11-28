function scr_enemy_doors_unmark()
{
    with (o_door_parent)
    {
        var value = scr_door_is_closed(id) ? 1000000 : 2;
        var _placelist = placelist;
        var _count = array_length(_placelist);
        var _door_id = id;
        
        for (var i = 0; i < _count; i += 2)
        {
            var _x = (x div 26) + _placelist[i];
            var _y = (y div 26) + _placelist[i + 1];
            var _weight_write = true;
            var _inst_posgrid = ds_grid_get_ext(o_controller.posgrid, _x, _y, -4);
            var _inst_markgrid = ds_grid_get_ext(o_controller.markgrid, _x, _y, -4);
            
            with (_inst_posgrid)
            {
                if (id != _door_id)
                    _weight_write = false;
            }
            
            with (_inst_markgrid)
                _weight_write = false;
            
            if (_weight_write)
                scr_collision_add(o_controller.newgrid, _x, _y, value, false);
        }
    }
}
