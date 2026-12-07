function scr_dungeon_debug_draw_gui()
{
    draw_set_color(c_white);
    draw_set_alpha(0.4);
    draw_text_transformed(20, 40, "Git: " + string(scr_debug_get_source_hash()), 1, 1, 0);
    draw_set_alpha(1);
    var _offset_left = 0;
    var _offset_top = 0;
    var _offset_right = 0;
    var _offset_bottom = 0;
    
    if (global.displayMode == "windowed")
    {
        _offset_left = global.gameframe_offset_left + 1;
        _offset_top = global.gameframe_offset_top + 20;
        _offset_right = global.gameframe_offset_right + 3;
        _offset_bottom = global.gameframe_offset_bottom;
    }
    
    if (global.displayMode == "fullscreenBorderless" || global.displayMode == "fullscreenExclusive")
    {
        _w = global.window_width;
        _h = global.window_height;
    }
    
    var _resolutionDataArray = scr_cameraResolutionGet();
    var _width = _resolutionDataArray[0];
    var _height = _resolutionDataArray[1];
    var _scale = _resolutionDataArray[2];
    var _offsetX = global.gameframe_offset_left * _scale;
    var _offsetY = global.gameframe_offset_top * _scale;
    var _statstic = o_dungeon_controller.statstic;
    var _logArray = o_dungeon_controller.logArray;
    var _previousFont = draw_get_font();
    var _cornerSize = 17;
    var _xx = ((_width - _width - 30) + _offsetX) - 100;
    var _yy = _offsetY;
    var _size = array_length(_statstic);
    var _w = 1;
    var _h = string_height(_statstic[0]) * _size;
    var _hgap = string_height(_statstic[0]);
    var _gap = 0;
    var _leftX = 65;
    var _leftY = 90;
    var _ww;
    
    for (var i = 0; i < _size; i++)
    {
        _ww = string_width(_statstic[i]);
        _w = (_ww > _w) ? _ww : _w;
    }
    
    _w += (_cornerSize * 2);
    scr_dungeon_debug_draw_hover(_leftX, _yy + _leftY, _w, _h + (_cornerSize * 2));
    
    for (var i = 0; i < _size; i++)
    {
        draw_text(_leftX + _cornerSize, _yy + _leftY + _gap + _cornerSize, _statstic[i]);
        _gap += _hgap;
    }
    
    _size = array_length(_logArray);
    _w = 100;
    _h = string_height(_logArray[0]) * _size;
    
    for (var i = 0; i < _size; i++)
    {
        _ww = 12.2 * string_length(_logArray[i]);
        _w = (_ww > _w) ? _ww : _w;
    }
    
    _xx = _width - _ww - 25;
    scr_dungeon_debug_draw_hover(_xx, _yy + 35, _ww, _h + 15);
    scr_dungeon_debug_draw_button(_xx + 15, _yy + _h, "Restart", scr_dungeonManualRestart);
    scr_dungeon_debug_draw_button(_xx + 90, _yy + _h, "gSave", scr_console_gsave);
    scr_dungeon_debug_draw_button(_xx + 155, _yy + _h, "gLoad", scr_console_gload);
    _size = array_length(_logArray);
    _gap = 30;
    
    for (var i = 0; i < _size; i++)
    {
        draw_text(_xx + 15, _yy + 15 + _gap, _logArray[i]);
        _gap += 20;
    }
    
    draw_set_font(_previousFont);
    
    if (instance_exists(o_dungeon_controller) && o_dungeon_controller.canManualRestart && !o_dungeon_controller.isCustomLoad && instance_exists(o_controller))
    {
        if (global.debugTile)
            scr_dungeon_debug_draw_debugtile();
        
        scr_dungeon_debug_draw_minimap();
    }
}
