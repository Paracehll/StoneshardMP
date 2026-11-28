function scr_onUnitEffectDestroy(arg0, arg1 = true)
{
    with (arg0)
    {
        if (arg1)
        {
            isDestroyable = true;
            scr_onUnitEffectStateUpdate(id, 3);
        }
        else
        {
            instance_destroy(id);
        }
    }
    
    return -4;
}
