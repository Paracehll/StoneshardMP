function scr_console_caravan_events_test(arg0)
{
    if (global.caravan_events_test)
    {
        global.caravan_events_test = false;
        scr_console_output_list("caravan events test is off", red);
    }
    else
    {
        global.caravan_events_test = true;
        scr_console_output_list("caravan events test is ON", green);
    }
}
