function scr_console_weatherinfo()
{
    if (global.weatherInfo)
    {
        global.weatherInfo = false;
        scr_console_output_list("Weather information is OFF", red);
    }
    else
    {
        global.weatherInfo = true;
        scr_console_output_list("Weather information is ON", green);
    }
}
