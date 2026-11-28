function scr_dungeonDangerDraw(arg0, arg1, arg2, arg3 = 2, arg4 = 1, arg5 = 1)
{
    var _width = (sprite_get_width(s_dungeon_skull_icon) + arg3) * arg4;
    var _height = sprite_get_height(s_dungeon_skull_icon) * arg4;
    var _color = scr_dungeonDangerGetColor(arg2);
    
    for (var _i = 0; _i < arg2; _i++)
        draw_sprite_ext(s_dungeon_skull_icon, 0, arg0 + (_width * _i), arg1, arg4, arg4, 0, _color, arg5);
}
