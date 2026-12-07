function scr_water_pattern_down()
{
    i = room_width / 2 / 26;
    
    while (i < (room_width / 26))
    {
        scr_water_draw(room_height / 2 / 26, i);
        i++;
    }
}
