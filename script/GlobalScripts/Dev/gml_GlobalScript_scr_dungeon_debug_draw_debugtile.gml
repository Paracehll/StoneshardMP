function scr_dungeon_debug_draw_debugtile()
{
    var _resolutionDataArray = scr_cameraResolutionGet();
    var _width = _resolutionDataArray[0];
    var _height = _resolutionDataArray[1];
    var _scale = _resolutionDataArray[2];
    var xx = device_mouse_x(0) div 26;
    var yy = device_mouse_y(0) div 26;
    xx = clamp(xx, 0, (room_width div 26) - 1);
    yy = clamp(yy, 0, (room_height div 26) - 1);
    var tile = scr_dungeonGetTile(xx, yy);
    var collisionArray = array_create(0);
    var _list = __dsDebuggerListCreate();
    var _type = !__is_undefined(tile) ? tile.Type : "Null";
    
    if (variable_struct_exists(tile, "clear"))
        _type += " <Clear>";
    
    array_push(collisionArray, "Type: " + _type);
    
    if (!__is_undefined(tile))
    {
        var tileArray = tile.ObjectsArray;
        var size = array_length(tileArray);
        
        if (size > 0)
        {
            array_push(collisionArray, "===In the grid===");
            
            for (var i = 0; i < size; i++)
            {
                var objName = tileArray[i].Name;
                array_push(collisionArray, objName);
            }
        }
    }
    
    array_push(collisionArray, "===In the collision===");
    collision_point_list(mouse_x, mouse_y, all, true, true, _list, false);
    var _size = ds_list_size(_list);
    
    for (var i = 0; i < _size; i++)
    {
        var _obj = ds_list_find_value(_list, i);
        var _name = object_get_name(_obj.object_index);
        
        if (_name == "o_floor_target" || _name == "o_health_vignette_effect")
            continue;
        
        array_push(collisionArray, _name + " d: " + string(_obj.depth));
        var _cl = camera_get_view_x(view_camera[0]);
        var _ct = camera_get_view_y(view_camera[0]);
        var _off_x = _obj.x - _obj.sprite_xoffset - _cl;
        var _off_y = _obj.y - _obj.sprite_yoffset - _ct;
        var _off_x_percent = _off_x / camera_get_view_width(view_camera[0]);
        var _off_y_percent = _off_y / camera_get_view_height(view_camera[0]);
        var _spriteWidth = _obj.sprite_width * _scale;
        var _spriteHeight = _obj.sprite_height * _scale;
        var _gui_x = _off_x_percent * display_get_gui_width();
        var _gui_y = _off_y_percent * display_get_gui_height();
        draw_set_color(c_red);
        draw_rectangle(_gui_x, _gui_y, _gui_x + _spriteWidth, _gui_y + _spriteHeight, true);
        draw_text_ext_transformed(_gui_x, _gui_y, "index: " + string(_obj.image_index), 10, 300, 0.7, 0.7, image_angle);
        draw_text_ext_transformed(_gui_x, _gui_y + 15, "depth: " + string(_obj.depth), 10, 300, 0.7, 0.7, image_angle);
        draw_set_color(c_white);
    }
    
    var _x = window_mouse_get_x() + 55;
    var _y = window_mouse_get_y();
    _size = array_length(collisionArray);
    var _line = 0;
    _width = 0;
    _height = (_size * 24) + 16;
    
    for (var i = 0; i < _size; i++)
        _width = max(_width, string_width(collisionArray[i]));
    
    _width += 16;
    scr_hoversDrawBoard(_x - 8, _y - 8, _width, _height);
    
    for (var i = 0; i < _size; i++)
    {
        scr_drawText(_x, _y + _line, collisionArray[i], 16777215, 0, 0, global.f_dmg, 1);
        _line += 24;
    }
    
    _list = __dsDebuggerListDestroy(_list);
}
