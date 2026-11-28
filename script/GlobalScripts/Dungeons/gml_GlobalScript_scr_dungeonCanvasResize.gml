function scr_dungeonCanvasResize()
{
    var _edgeOffset = 16;
    var _minMax = scr_dungeonGetMinMax();
    var _minX = _minMax[0];
    var _minY = _minMax[1];
    var _maxX = _minMax[2];
    var _maxY = _minMax[3];
    var _size = ds_list_size(floorRoomsList);
    
    for (var i = 0; i < _size; i++)
    {
        var _room = ds_list_find_value(floorRoomsList, i);
        
        with (_room)
        {
            X = (X - _minX) + (_edgeOffset div 2);
            Y = (Y - _minY) + (_edgeOffset div 2);
        }
    }
    
    var _newWidth = (_maxX - _minX) + _edgeOffset;
    var _newHeight = (_maxY - _minY) + _edgeOffset;
    room_width = _newWidth * 26;
    room_height = _newHeight * 26;
    ds_grid_add_grid_region(canvasGrid, canvasGrid, _minX, _minY, _maxX, _maxY, _edgeOffset div 2, _edgeOffset div 2);
    ds_grid_add_grid_region(blackWall, blackWall, _minX, _minY, _maxX, _maxY, _edgeOffset div 2, _edgeOffset div 2);
    ds_grid_resize(canvasGrid, _newWidth, _newHeight);
    ds_grid_resize(blackWall, _newWidth, _newHeight);
    
    for (var i = 0; i < _size; i++)
    {
        var _room = ds_list_find_value(floorRoomsList, i);
        scr_dungeonAddRoomOnCanvas(_room);
    }
    
    instance_create_depth(-50, -50, 0, o_controller);
    
    if (!instance_exists(o_shader_start))
    {
        with (instance_create_depth(-50, -50, 0, o_shader_start))
        {
            var_color = other.settings.LightColor;
            var_color[0] /= 255;
            var_color[1] /= 255;
            var_color[2] /= 255;
            
            for (var i = 3; i < 24; i += 3)
            {
                var_color[i] = var_color[0];
                var_color[i + 1] = var_color[1];
                var_color[i + 2] = var_color[2];
            }
        }
    }
    
    instance_create_depth(0, 0, 0, o_fogrender);
}
