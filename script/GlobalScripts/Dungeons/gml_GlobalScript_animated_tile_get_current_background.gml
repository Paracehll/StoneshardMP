function animated_tile_get_current_background()
{
    var _cf = animated_tile_get_current_frame(argument[0]);
    var _fc = animated_tile_get_frame_count(argument[0]);
    
    if (_cf >= _fc)
        _cf = floor(_cf - (_fc * (_cf div _fc)));
    else
        _cf = floor(_cf);
    
    return ds_grid_get(animated_tiles, (UnknownEnum.Value_7 + _cf) - 1, argument[0]);
}

enum UnknownEnum
{
    Value_7 = 7
}
