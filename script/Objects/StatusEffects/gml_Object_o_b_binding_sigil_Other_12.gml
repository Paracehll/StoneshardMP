event_inherited();

if (target != owner)
{
    scr_onUnitEffectCreate(target, 2377, -201, 0, 0, true, false);
    
    with (owner)
    {
        scr_manasteal(other.damage, id, 33);
        
        with (scr_guiAnimation(1663, 1, 1, 0))
            scr_set_lt();
    }
}
