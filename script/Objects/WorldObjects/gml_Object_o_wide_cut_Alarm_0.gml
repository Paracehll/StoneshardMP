if (instance_exists(owner) && instance_exists(target))
{
    var _target = target;
    scr_skill_call_buff(6088, owner);
    var _add_bodypart;
    
    with (_target)
    {
        Body_Part_target = scr_choose_body_part();
        _add_bodypart = scr_choose_body_part();
        
        if (array_length(Body_Part_available) > 1)
        {
            while (Body_Part_target == _add_bodypart)
                _add_bodypart = scr_choose_body_part();
        }
    }
    
    var _pull_chance = math_round(80 + owner.STR + owner.AGL + owner.Knockback_Chance);
    
    with (owner)
    {
        scr_skill_hit();
        var hit = scr_skill_attack(other.type);
        
        if (is_deal_damage && attack_result != "fumble" && attack_result != "fumbleBlock")
        {
            if (scr_tile_distance(id, _target) > 1)
            {
                if (scr_chance_value(_pull_chance - _target.Knockback_Resistance))
                    scr_cast_knockback(id, _target, 1, true);
            }
            
            scr_BodyPartHit(_target, _target.last_damage_taken, _add_bodypart, _target.last_damage_taken);
        }
    }
}

event_inherited();
