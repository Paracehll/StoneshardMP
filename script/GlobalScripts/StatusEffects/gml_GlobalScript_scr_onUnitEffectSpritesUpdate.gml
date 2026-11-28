function scr_onUnitEffectSpritesUpdate(arg0, arg1 = -1, arg2 = -1, arg3 = -1, arg4 = true)
{
    with (arg0)
    {
        if (object_is(object_index, 1648))
        {
            if (arg1 != -1)
            {
                spriteIndexStart = arg1;
                
                if (state == 1)
                    scr_onUnitEffectSpriteUpdate(id, spriteIndexStart, arg4);
            }
            
            if (arg2 != -1)
            {
                spriteIndexLoop = arg2;
                
                if (state == 2)
                    scr_onUnitEffectSpriteUpdate(id, spriteIndexLoop, arg4);
            }
            
            if (arg3 != -1)
            {
                spriteIndexEnd = arg3;
                
                if (state == 3)
                    scr_onUnitEffectSpriteUpdate(id, spriteIndexEnd, arg4);
            }
        }
    }
}
