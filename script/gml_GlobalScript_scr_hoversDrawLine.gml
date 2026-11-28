function scr_hoversDrawLine(arg0, arg1, arg2, arg3, arg4 = 1)
{
    var _offsetY = (arg3 / 2) - (2 * arg4);
    var _lineWidth = (arg2 / 2) - (10 * arg4);
    arg1 += _offsetY;
    draw_sprite_ext(s_hover_line_left, 0, arg0, arg1, arg4, arg4, 0, c_white, 1);
    draw_sprite_ext(s_hover_line_mid, 0, arg0 + (arg2 / 2), arg1, arg4, arg4, 0, c_white, 1);
    draw_sprite_ext(s_hover_line_right, 0, arg0 + arg2, arg1, arg4, arg4, 0, c_white, 1);
    draw_sprite_ext(s_hover_point_shadow, 0, arg0 + (6 * arg4), arg1 + (1 * arg4), _lineWidth, arg4, 0, c_white, 1);
    draw_sprite_ext(s_hover_point_shadow, 0, arg0 + (arg2 / 2) + (5 * arg4), arg1 + (1 * arg4), _lineWidth, arg4, 0, c_white, 1);
}
