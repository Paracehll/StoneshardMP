function scr_onUnitEffectSpritePlayOnce(arg0, arg1)
{
    with (arg0)
    {
        if (object_is(object_index, 1648))
        {
            spriteIndexPlayOnce = arg1;
            scr_onUnitEffectStateUpdate(id, state, true);
        }
    }
}
