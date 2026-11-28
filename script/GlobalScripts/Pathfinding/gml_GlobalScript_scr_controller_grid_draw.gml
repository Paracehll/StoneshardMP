function scr_controller_grid_draw()
{
    draw_set_halign(fa_center);
    var _grid = posgrid;
    var _width = ds_grid_width(_grid);
    var _height = ds_grid_height(_grid);
    var cam = view_camera[view_current];
    var vx = camera_get_view_x(cam);
    var vy = camera_get_view_y(cam);
    var vx2 = vx + camera_get_view_width(cam);
    var vy2 = vy + camera_get_view_height(cam);
    vx = vx div 26;
    vy = vy div 26;
    vx2 = (vx2 div 26) + 1;
    vy2 = (vy2 div 26) + 1;
    vx = clamp(vx, 0, _width - 1);
    vy = clamp(vy, 0, _height - 1);
    vx2 = clamp(vx2, 0, _width - 1);
    vy2 = clamp(vy2, 0, _height - 1);
    
    for (var i = vx; i < vx2; i++)
    {
        for (var j = vy; j < vy2; j++)
        {
            var val = ds_grid_get_ext(_grid, i, j);
            
            if (val != -4 && !__is_undefined(val))
            {
                if (instance_exists(val))
                {
                    draw_sprite_ext(s_indicator, 0, i * 26, j * 26, 1, 1, 0, make_colour_rgb(125, 125, 125), 0.1);
                    draw_text_transformed((i * 26) + 13, (j * 26) + 13, round(val), 0.5, 0.5, 0);
                }
                else
                {
                    draw_sprite_ext(s_indicator, 0, i * 26, j * 26, 1, 1, 0, make_colour_rgb(125, 125, 125), 0.1);
                    draw_set_color(merge_color(c_red, c_white, 0.25));
                    draw_text_transformed((i * 26) + 13, (j * 26) + 13, round(val), 0.5, 0.5, 0);
                    draw_set_color(c_white);
                }
            }
        }
    }
    
    draw_set_halign(fa_left);
}
