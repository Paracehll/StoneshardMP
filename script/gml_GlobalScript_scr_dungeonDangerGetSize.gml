function scr_dungeonDangerGetSize(arg0, arg1 = 2, arg2 = 1)
{
    return [((arg0 * (sprite_get_width(s_dungeon_skull_icon) + arg1)) - arg1) * arg2, sprite_get_height(s_dungeon_skull_icon) * arg2];
}
