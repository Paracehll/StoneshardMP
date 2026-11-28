function scr_dungeon_debug_draw_hover(arg0, arg1, arg2, arg3)
{
    var _sprite = 6970;
    var _cornerSize = 17;
    draw_sprite_ext(s_point, 0, arg0, arg1, arg2, arg3, 0, make_color_rgb(27, 25, 38), 1);
    draw_sprite_ext(s_wline, 0, arg0, arg1, arg2, 1, 0, c_white, 1);
    draw_sprite_ext(s_wline, 1, arg0, (arg1 + arg3) - 5, arg2, 1, 0, c_white, 1);
    draw_sprite_ext(s_point, 0, arg0, arg1, arg2, 1, 0, make_color_rgb(17, 16, 26), 1);
    draw_sprite_ext(s_hline, 0, arg0, arg1, 1, arg3, 0, c_white, 1);
    draw_sprite_ext(s_hline, 0, (arg0 + arg2) - 5, arg1, 1, arg3, 0, c_white, 1);
    draw_sprite(_sprite, 0, arg0, arg1);
    draw_sprite(_sprite, 1, (arg0 + arg2) - _cornerSize, arg1);
    draw_sprite(_sprite, 2, arg0, (arg1 + arg3) - _cornerSize);
    draw_sprite(_sprite, 3, (arg0 + arg2) - _cornerSize, (arg1 + arg3) - _cornerSize);
}
