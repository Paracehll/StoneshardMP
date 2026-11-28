function scr_hoversDrawBoard(arg0, arg1, arg2, arg3, arg4 = 1, arg5 = true, arg6 = 6970)
{
    var _lineHorizontalHeight = sprite_get_height(s_wline) * arg4;
    var _lineVerticalWidth = sprite_get_width(s_hline) * arg4;
    var _cornerWidth = sprite_get_width(arg6) * arg4;
    var _cornerHeight = sprite_get_height(arg6) * arg4;
    
    if (arg5)
        draw_sprite_ext(s_point, 0, arg0, arg1, arg2, arg3, 0, make_color_rgb(27, 25, 38), 1);
    
    draw_sprite_ext(s_wline, 0, arg0, arg1, arg2, arg4, 0, c_white, 1);
    draw_sprite_ext(s_wline, 1, arg0, (arg1 + arg3) - _lineHorizontalHeight, arg2, arg4, 0, c_white, 1);
    draw_sprite_ext(s_point, 0, arg0, arg1 + _lineHorizontalHeight, arg2, arg4, 0, make_color_rgb(17, 16, 26), 1);
    draw_sprite_ext(s_hline, 0, arg0, arg1, arg4, arg3, 0, c_white, 1);
    draw_sprite_ext(s_hline, 1, (arg0 + arg2) - _lineVerticalWidth, arg1, arg4, arg3, 0, c_white, 1);
    draw_sprite_ext(arg6, 0, arg0, arg1, arg4, arg4, 0, c_white, 1);
    draw_sprite_ext(arg6, 1, (arg0 + arg2) - _cornerWidth, arg1, arg4, arg4, 0, c_white, 1);
    draw_sprite_ext(arg6, 2, arg0, (arg1 + arg3) - _cornerHeight, arg4, arg4, 0, c_white, 1);
    draw_sprite_ext(arg6, 3, (arg0 + arg2) - _cornerWidth, (arg1 + arg3) - _cornerHeight, arg4, arg4, 0, c_white, 1);
}
