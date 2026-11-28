function scr_globalmapDrawBoard(arg0, arg1, arg2, arg3, arg4 = 1)
{
    draw_sprite_ext(s_point, 0, arg0 + (5 * arg4), arg1 + (5 * arg4), arg2 - (10 * arg4), arg3 - (10 * arg4), 0, make_color_rgb(27, 25, 38), 1);
    draw_sprite_ext(s_gui_context_top_line, 0, arg0 + (1 * arg4), arg1, arg2 - (2 * arg4), arg4, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_bot_line, 0, arg0 + (1 * arg4), (arg1 + arg3) - (14 * arg4), arg2 - (2 * arg4), arg4, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_mid_line_left, 0, arg0, arg1 + (2 * arg4), arg4, (arg3 - (4 * arg4)) / 3, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_mid_line_right, 0, (arg0 + arg2) - (1 * arg4), arg1 + (2 * arg4), arg4, (arg3 - (4 * arg4)) / 3, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_topleft, 0, arg0, arg1, arg4, arg4, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_topmid, 0, arg0 + (arg2 / 2), arg1, arg4, arg4, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_topright, 0, (arg0 + arg2) - (1 * arg4), arg1, arg4, arg4, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_botleft, 0, arg0, (arg1 + arg3) - (14 * arg4), arg4, arg4, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_botmid, 0, arg0 + (arg2 / 2), (arg1 + arg3) - (14 * arg4), arg4, arg4, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_botright, 0, (arg0 + arg2) - (1 * arg4), (arg1 + arg3) - (14 * arg4), arg4, arg4, 0, c_white, 1);
}
