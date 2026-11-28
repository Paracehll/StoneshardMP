function scr_can_interract_posgrid(arg0, arg1)
{
    if (instance_exists(o_player))
    {
        var _is_torch = instance_is(arg0, 3713);
        
        if (_is_torch)
        {
            var _px = o_player.grid_x;
            var _py = o_player.grid_y;
            var _tx = arg0.grid_x;
            var _ty = arg0.grid_y + 1;
            var _can_interact = (_px == _tx && _py == (_ty + 1)) || (_px == (_tx + 1) && _py == (_ty + 1)) || (_px == (_tx - 1) && _py == (_ty + 1));
            
            if (_can_interact)
                return true;
        }
        else
        {
            var _array_size = array_length(arg0.placelist);
            
            for (var i = 0; i < _array_size; i += 2)
            {
                var _x = arg0.grid_x + arg0.placelist[i];
                var _y = arg0.grid_y + arg0.placelist[i + 1];
                var _inst = ds_grid_get_ext(o_controller.posgrid, _x, _y);
                
                if (_inst)
                {
                    var _dist = scr_tile_distance_xy(o_player.grid_x, o_player.grid_y, _x, _y, true);
                    
                    if (_dist <= arg1)
                        return true;
                }
            }
        }
    }
    
    return false;
}
