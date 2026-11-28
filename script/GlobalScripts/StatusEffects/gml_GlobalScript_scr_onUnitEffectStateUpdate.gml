function scr_onUnitEffectStateUpdate(arg0, arg1, arg2 = false)
{
    with (arg0)
    {
        if (arg2 || arg1 != state)
        {
            statePrevious = state;
            state = arg1;
            event_user(0);
        }
    }
}
