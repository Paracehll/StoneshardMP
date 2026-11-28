function astar_grid_draw_view(arg0)
{
    var cam = view_camera[view_current];
    var vx = camera_get_view_x(cam);
    var vy = camera_get_view_y(cam);
    var vx2 = vx + camera_get_view_width(cam);
    var vy2 = vy + camera_get_view_height(cam);
    vx = vx div arg0.cell_width;
    vy = vy div arg0.cell_height;
    vx2 = (vx2 div arg0.cell_width) + 1;
    vy2 = (vy2 div arg0.cell_height) + 1;
    
    for (var i = vx; i < vx2; i++)
    {
        for (var j = vy; j < vy2; j++)
        {
            var color = 65280;
            var write_value = false;
            var _corrupt = false;
            
            if (i >= arg0.width || j >= arg0.height || i < 0 || j < 0)
                continue;
            
            var _offset = (j * arg0.width * 4) + (i * 4);
            var _buffer_value = buffer_peek(arg0.buff_grid, _offset, buffer_u32);
            
            if (_buffer_value == 1000000)
            {
                color = 255;
            }
            else if (_buffer_value != 2)
            {
                write_value = true;
                color = 16777215;
            }
            
            var _wvalue = _buffer_value;
            
            if (ds_grid_get(arg0.grid, i, j) != _buffer_value)
                _corrupt = true;
            
            draw_sprite_ext(s_point, 0, i * arg0.cell_width, j * arg0.cell_height, arg0.cell_width, arg0.cell_height, 0, color, 0.3);
            
            if (write_value)
            {
                draw_set_color(c_black);
                draw_set_alpha(0.6);
                draw_text(i * arg0.cell_width, j * arg0.cell_height, string(_wvalue));
            }
            
            if (_corrupt)
            {
                draw_set_color(c_black);
                draw_set_alpha(0.6);
                draw_text(i * arg0.cell_width, j * arg0.cell_height, "c");
            }
        }
    }
    
    draw_set_color(c_white);
    draw_set_alpha(1);
}
