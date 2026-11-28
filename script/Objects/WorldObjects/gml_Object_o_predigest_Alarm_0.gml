if (instance_exists(owner) && instance_exists(target))
{
    var _hit = 0;
    
    with (owner)
        _hit = scr_skill_attack();
    
    with (target)
    {
        with (scr_guiAnimation(15870, 1, 1, 0))
            scr_set_lt();
    }
    
    if (_hit && instance_exists(target) && scr_chance_value(25 - target.Caustic_Resistance))
        scr_effect_create(5913, 3, target, target);
}

event_inherited();
