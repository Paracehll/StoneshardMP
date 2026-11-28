function scr_water_pattern_right()
{
    i = room_width / 2 / 26;
    
    while (i < (room_width / 26))
    {
        scr_water_draw(i, room_height / 2 / 26);
        i++;
    }
}
