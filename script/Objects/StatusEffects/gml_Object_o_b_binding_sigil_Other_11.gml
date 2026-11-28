event_inherited();

if (target == owner)
{
    alarm[6] = 9;
    scr_onUnitEffectSpritePlayOnce(sigil_target_effect_id, 1680);
    
    with (owner)
    {
        with (scr_guiAnimation(1665, 1, 1, 0))
            scr_set_lt();
    }
}
