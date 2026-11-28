function is_visible(arg0 = id, arg1 = false)
{
    var _visible = true;
    
    with (arg0)
    {
        if (arg1)
            return visible;
        
        if (grid_x >= 0 && grid_y >= 0 && grid_x < (room_width div 26) && grid_y < (room_height div 26))
            _visible = scr_checkUnitFogVisible(arg0);
    }
    
    return _visible;
}
