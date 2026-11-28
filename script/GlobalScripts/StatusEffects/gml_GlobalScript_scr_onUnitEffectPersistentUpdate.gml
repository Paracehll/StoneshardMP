function scr_onUnitEffectPersistentUpdate(arg0, arg1)
{
    with (arg0)
    {
        if (persistent != arg1)
        {
            persistent = arg1;
            event_user(11);
        }
    }
}
