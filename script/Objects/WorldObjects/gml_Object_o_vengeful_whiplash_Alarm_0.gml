if (instance_exists(owner) && instance_exists(target))
{
    var _target = target;
    
    with (owner)
    {
        scr_hit_deformation(_target, 5660);
        
        with (_target)
        {
            with (scr_guiAnimation(1768, 1, 1, 0))
                scr_set_lt();
        }
        
        var hit = scr_skill_attack();
        
        if (hit && is_deal_damage)
        {
            with (_target)
            {
                scr_temp_effect_update(3463, id, "Bleeding_Resistance", -6, 9, 3);
                scr_temp_effect_update(3463, id, "Knockback_Resistance", -6, 9, 3);
                scr_temp_effect_update(3463, id, "Stun_Resistance", -6, 9, 3);
            }
        }
    }
}

event_inherited();
