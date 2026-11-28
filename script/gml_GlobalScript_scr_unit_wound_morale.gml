function scr_unit_wound_morale(arg0)
{
    global.__temp_variable__ = arg0;
    scr_unit_ally_process(false, scr_morale_ally_wound);
}
