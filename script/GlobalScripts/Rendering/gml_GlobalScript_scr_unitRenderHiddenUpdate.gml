function scr_unitRenderHiddenUpdate(arg0, arg1)
{
    with (arg0)
    {
        if (isHidden != arg1)
        {
            isHidden = arg1;
            scr_onUnitEffectsVisibleUpdate(id, isHidden);
        }
    }
}
