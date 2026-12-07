function scr_water_pattern_up()
{
    for (i = 0; i < (room_width / 2 / 26); i++)
        scr_water_draw(room_height / 2 / 26, i);
}
