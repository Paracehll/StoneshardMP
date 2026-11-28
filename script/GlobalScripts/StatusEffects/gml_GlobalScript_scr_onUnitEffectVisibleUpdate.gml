function scr_onUnitEffectVisibleUpdate(arg0, arg1)
{
    with (arg0)
    {
        if (visible != arg1)
        {
            visible = arg1;
            event_user(12);
        }
    }
}
