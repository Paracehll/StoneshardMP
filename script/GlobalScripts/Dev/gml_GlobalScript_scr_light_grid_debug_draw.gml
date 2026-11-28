function scr_light_grid_debug_draw()
{
    draw_set_halign(fa_center);
    var _grid = global.__light_grid;
    var _width = ds_grid_width(_grid);
    var _height = ds_grid_height(_grid);
    var _cam = view_camera[view_current];
    var _vx = camera_get_view_x(_cam);
    var _vy = camera_get_view_y(_cam);
    var _vx2 = _vx + camera_get_view_width(_cam);
    var _vy2 = _vy + camera_get_view_height(_cam);
    _vx = _vx div 26;
    _vy = _vy div 26;
    _vx2 = (_vx2 div 26) + 1;
    _vy2 = (_vy2 div 26) + 1;
    _vx = clamp(_vx, 0, _width - 1);
    _vy = clamp(_vy, 0, _height - 1);
    _vx2 = clamp(_vx2, 0, _width - 1);
    _vy2 = clamp(_vy2, 0, _height - 1);
    draw_set_color(c_orange);
    draw_set_alpha(0.4);
    
    for (var i = _vx; i < _vx2; i++)
    {
        for (var j = _vy; j < _vy2; j++)
        {
            var _value = ds_grid_get(_grid, i, j);
            
            if (_value > 0)
                draw_rectangle(i * 26, j * 26, (i + 1) * 26, (j + 1) * 26, false);
        }
    }
    
    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
}

function scr_light_grid_fire_debug_draw()
{
    draw_set_halign(fa_center);
    var _grid = global.__light_grid_fire;
    var _width = ds_grid_width(_grid);
    var _height = ds_grid_height(_grid);
    var _cam = view_camera[view_current];
    var _vx = camera_get_view_x(_cam);
    var _vy = camera_get_view_y(_cam);
    var _vx2 = _vx + camera_get_view_width(_cam);
    var _vy2 = _vy + camera_get_view_height(_cam);
    _vx = _vx div 26;
    _vy = _vy div 26;
    _vx2 = (_vx2 div 26) + 1;
    _vy2 = (_vy2 div 26) + 1;
    _vx = clamp(_vx, 0, _width - 1);
    _vy = clamp(_vy, 0, _height - 1);
    _vx2 = clamp(_vx2, 0, _width - 1);
    _vy2 = clamp(_vy2, 0, _height - 1);
    draw_set_color(c_white);
    draw_set_alpha(0.75);
    
    for (var i = _vx; i < _vx2; i++)
    {
        for (var j = _vy; j < _vy2; j++)
        {
            var _value = ds_grid_get(_grid, i, j);
            
            if (_value != -4)
                draw_text_transformed((i * 26) + 13, (j * 26) + 13, _value, 0.3, 0.3, 0);
        }
    }
    
    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
}
