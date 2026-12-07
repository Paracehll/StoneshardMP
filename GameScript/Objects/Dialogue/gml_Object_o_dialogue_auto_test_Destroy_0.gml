if (game_get_speed(gamespeed_fps) > 40)
{
    display_reset(display_aa, global.vsync);
    game_set_speed(40, gamespeed_fps);
}
