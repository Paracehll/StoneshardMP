if (instance_exists(maskEffect) && !global.Upspeed)
{
    if (!maskEffect.isDestroyable)
    {
        ai_is_on = false;
        scr_onUnitEffectDestroy(maskEffect);
    }
    
    Unbreakable = true;
    exit;
}

event_inherited();
