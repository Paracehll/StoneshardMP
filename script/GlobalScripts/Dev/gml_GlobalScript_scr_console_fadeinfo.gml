function scr_console_fadeinfo()
{
    if (global.fadeInfo)
    {
        global.fadeInfo = false;
        scr_console_output_list("Fade information is OFF", red);
    }
    else
    {
        global.fadeInfo = true;
        scr_console_output_list("Fade information is ON", green);
    }
}
