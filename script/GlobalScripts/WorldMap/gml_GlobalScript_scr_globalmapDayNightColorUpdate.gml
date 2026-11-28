function scr_globalmapDayNightColorUpdate()
{
    with (o_globalmap)
    {
        dayNightColorArray = scr_dayNightGetColorRGB(global.dayNightGlmapColorsArray);
        dayNightColor = make_color_rgb(dayNightColorArray[0], dayNightColorArray[1], dayNightColorArray[2]);
    }
}
