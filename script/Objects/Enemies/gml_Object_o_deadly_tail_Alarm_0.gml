if (instance_exists(target))
{
    var _hit = -4;
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        _hit = scr_skill_attack();
    }
    
    if (_hit)
    {
        if (scr_chance_value(33 - target.Poison_Resistance))
            scr_effect_create(5911, 6, target, target);
        else if (scr_chance_value(33 - scr_get_body_resistance(target, target.Body_Part)))
            scr_effect_create(5935, 6, target, target);
        else if (scr_chance_value(33 - target.Unholy_Resistance))
            scr_effect_create(5929, 6, target, target);
    }
}

event_inherited();
