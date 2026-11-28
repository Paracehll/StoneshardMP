function scr_wallgrid_draw()
{
    var cam = view_camera[view_current];
    var vx = camera_get_view_x(cam);
    var vy = camera_get_view_y(cam);
    var vx2 = vx + camera_get_view_width(cam);
    var vy2 = vy + camera_get_view_height(cam);
    vx = vx div 26;
    vy = vy div 26;
    vx2 = (vx2 div 26) + 1;
    vy2 = (vy2 div 26) + 1;
    var losgrid = o_controller.wallgrid;
    var _w = ds_grid_width(losgrid);
    var _h = ds_grid_height(losgrid);
    var b = 1;
    var bb = b * 2;
    
    for (var i = vx; i < vx2; i++)
    {
        for (var j = vy; j < vy2; j++)
        {
            var color = 16777215;
            var write_value = false;
            _value = ds_grid_get_ext(losgrid, i, j, 0);
            
            if (i >= _w || j >= _h)
                continue;
            
            if (_value > 0)
            {
                switch (_value)
                {
                    case 1:
                        color = 255;
                        break;
                    
                    case 2:
                        color = 16711680;
                        break;
                    
                    case 5:
                        color = 4235519;
                        break;
                    
                    default:
                        color = 16776960;
                        break;
                }
            }
            
            draw_sprite_ext(s_point, 0, (i * 26) + b, (j * 26) + b, 26 - bb, 26 - bb, 0, color, 0.15);
        }
    }
    
    draw_set_color(c_white);
    draw_set_alpha(1);
    var _mouse_x = mouse_x div 26;
    var _mouse_y = mouse_y div 26;
    var _text = "LOS flags:\n";
    var _value = ds_grid_get_ext(losgrid, _mouse_x, _mouse_y, 0);
    
    if (_value > 0)
    {
        if (_value & 1)
            _text += "LOS COMMON\n";
        
        if (_value & 4)
            _text += "LOS_ONLY_WALL\n";
        
        if (_value & 2)
            _text += "LOS_PROJ\n";
        
        if (_value & 16)
            _text += "LOS_NOVISION\n";
    }
    else
    {
        _text += "LOS_IGNORE";
    }
    
    draw_text(mouse_x, mouse_y + 16, _text);
}
