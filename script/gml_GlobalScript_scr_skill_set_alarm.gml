function scr_skill_set_alarm(arg0, arg1, arg2, arg3 = 1, arg4 = id)
{
    var _is_visible = is_visible(arg4);
    
    if (!_is_visible)
        arg1 = arg3;
    
    with (arg2)
    {
        if (arg1 == 0)
            event_perform(ev_alarm, arg0);
        else
            alarm[arg0] = arg1;
    }
}
