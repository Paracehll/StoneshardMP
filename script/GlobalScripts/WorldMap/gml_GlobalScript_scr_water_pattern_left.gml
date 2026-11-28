function scr_water_pattern_left()
{
    for (i = 0; i < (room_width / 2 / 26); i++)
        scr_water_draw(i, room_height / 2 / 26);
}
