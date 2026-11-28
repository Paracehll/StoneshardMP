function astar_type_grid_debug_draw(arg0)
{
    var _cam = view_camera[view_current];
    var _vx = camera_get_view_x(_cam);
    var _vy = camera_get_view_y(_cam);
    var _vx2 = _vx + camera_get_view_width(_cam);
    var _vy2 = _vy + camera_get_view_height(_cam);
    _vx = _vx div 26;
    _vy = _vy div 26;
    _vx2 = (_vx2 div 26) + 1;
    _vy2 = (_vy2 div 26) + 1;
    
    for (var i = _vx; i < _vx2; i++)
    {
        for (var j = _vy; j < _vy2; j++)
        {
            var _color = 65280;
            var _write_value = false;
            
            if (i >= arg0.width || j >= arg0.height || i < 0 || j < 0)
                continue;
            
            var _buffer_value = astar_type_get(arg0, i, j);
            
            if (_buffer_value != 1)
                _write_value = true;
            
            draw_sprite_ext(s_point, 0, i * 26, j * 26, 26, 26, 0, _color, 0.3);
            
            if (_write_value)
            {
                draw_set_color(c_black);
                draw_set_alpha(0.8);
                draw_text(i * 26, j * 26, string(_buffer_value));
            }
        }
    }
    
    draw_set_color(c_white);
    draw_set_alpha(1);
}
