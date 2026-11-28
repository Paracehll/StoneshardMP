if (instance_exists(owner) && instance_exists(target))
{
    var _hit = 0;
    
    with (owner)
        _hit = scr_skill_attack("noWeapon");
    
    if (instance_exists(target) && _hit)
    {
        if (scr_chance_value(99 - target.Knockback_Resistance))
            scr_cast_knockback(owner, target, 2, false);
    }
}

event_inherited();
