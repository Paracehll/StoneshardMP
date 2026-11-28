function scr_enemy_path_trap_validate(arg0)
{
    var _count = path_get_number(arg0);
    var _resul = true;
    
    with (o_controller)
    {
        for (var i = 1; i < _count; i++)
        {
            var _x = path_get_point_x(arg0, i) div 26;
            var _y = path_get_point_y(arg0, i) div 26;
            
            with (ds_grid_get_ext(markgrid, _x, _y, -4))
            {
                if (object_is_ancestor(object_index, o_trap))
                    _resul = false;
            }
            
            if (!_resul)
                break;
        }
    }
    
    return _resul;
}
