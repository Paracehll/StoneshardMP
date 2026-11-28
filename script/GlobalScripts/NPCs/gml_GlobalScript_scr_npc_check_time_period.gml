function scr_npc_check_time_period(arg0)
{
    with (o_time_controller)
        return time_period == arg0;
    
    return false;
}
