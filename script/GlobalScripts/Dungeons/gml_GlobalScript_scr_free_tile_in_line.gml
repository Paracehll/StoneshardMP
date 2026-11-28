function scr_free_tile_in_line()
{
    var mass = array_create(0);
    
    if (instance_exists(owner) && instance_exists(target))
    {
        var _list = scr_bresenhams_line_get_list(owner.x, owner.y, target.x, target.y);
        var _size = ds_list_size(_list);
        
        for (var i = 0; i < _size; i += 2)
        {
            var _x = ds_list_find_value(_list, i) * 26;
            var _y = ds_list_find_value(_list, i + 1) * 26;
            
            if (__is_undefined(_x) || __is_undefined(_y))
                continue;
            
            _x = scr_round_cell(_x) + 13;
            _y = scr_round_cell(_y) + 13;
            
            if (!scr_pat_prototype(_x, _y, 0, 0) && !scr_tile_get_instance(_x, _y, 0, 0) && !scr_tile_mark_get_instance(_x div 26, _y div 26))
            {
                mass[0] = _x;
                mass[1] = _y;
                
                if (scr_chance_value(33))
                    break;
            }
        }
        
        _list = __dsDebuggerListDestroy(_list);
    }
    
    return mass;
}
