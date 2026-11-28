switch (state)
{
    case 1:
        if (spriteIndexPlayOnce != -1)
        {
            spriteIndexPlayOnce = -1;
            scr_onUnitEffectStateUpdate(id, 1, true);
        }
        else
        {
            scr_onUnitEffectStateUpdate(id, 2);
        }
        
        break;
    
    case 2:
        if (spriteIndexPlayOnce != -1)
        {
            spriteIndexPlayOnce = -1;
            scr_onUnitEffectStateUpdate(id, 2, true);
        }
        
        break;
    
    case 3:
        if (spriteIndexPlayOnce != -1)
        {
            spriteIndexPlayOnce = -1;
            scr_onUnitEffectStateUpdate(id, 3, true);
        }
        else
        {
            instance_destroy();
        }
        
        break;
}
