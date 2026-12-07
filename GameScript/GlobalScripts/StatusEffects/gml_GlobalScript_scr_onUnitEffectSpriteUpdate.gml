function scr_onUnitEffectSpriteUpdate(arg0, arg1, arg2 = true)
{
    with (arg0)
    {
        if (object_is(object_index, 1648))
        {
            sprite_index = arg1;
            
            if (arg2)
                image_index = 0;
            
            if (hasLight)
            {
                scr_disable_lt();
                
                if (sprite_index != s_empty)
                    scr_set_lt();
            }
        }
    }
}
