function scr_unit_hit_update()
{
    if (isVisible && diss > 0)
    {
        if (hit_effect_id == -4)
        {
            hit_effect_id = scr_onUnitEffectCreate(id, 1188, -100);
            scr_onUnitEffectStateUpdate(hit_effect_id, 2);
        }
    }
    else if (hit_effect_id != -4)
    {
        hit_effect_id = scr_onUnitEffectDestroy(hit_effect_id, false);
    }
}
