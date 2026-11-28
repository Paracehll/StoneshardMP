function scr_console_nopain()
{
    if (global.playerNoPain)
    {
        global.playerNoPain = false;
        scr_console_output_list("No pain is OFF", red);
    }
    else
    {
        global.playerNoPain = true;
        scr_console_output_list("No pain is ON", green);
    }
}
