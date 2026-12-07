if (instance_exists(owner) && instance_exists(target))
{
    var _hit, _attack_result;
    
    with (owner)
    {
        attack_type = "noWeapon";
        _hit = scr_skill_attack("noWeapon");
        _attack_result = attack_result;
    }
    
    var _is_knockback = false;
    
    if (_hit && _attack_result != "miss" && _attack_result != "fumble" && _attack_result != "fumbleBlock")
    {
        if (scr_chance_value((60 + (2 * owner.STR)) - target.Knockback_Resistance))
        {
            scr_cast_knockback(owner, target);
            _is_knockback = true;
        }
        
        var _stagger_chance = 80 + (2 * owner.AGL);
        
        with (target)
        {
            if (scr_chance_value(_stagger_chance - Knockback_Resistance))
            {
                var _stagger = scr_instance_exists_in_list(5917);
                
                if (!_stagger)
                {
                    scr_effect_create(5917, 2, id, other.owner);
                }
                else
                {
                    with (_stagger)
                        duration++;
                }
                
                scr_skill_call_passive(6596, other.owner);
            }
        }
        
        scr_skill_call_passive(6596, owner, target);
    }
    
    if (owner.attack_result != "miss")
    {
        scr_temp_effect_update(object_index, target, "Stun_Resistance", -(owner.AGL + owner.PRC), 4, 2);
        scr_temp_effect_update(object_index, target, "Knockback_Resistance", -(owner.AGL + owner.PRC), 4, 2);
        scr_temp_effect_update(object_index, target, "Block_Power", (-(3 * owner.STR) * target.Block_PowerMax) / 100, 4, 2);
        scr_temp_effect_update(object_index, target, "Crit_Avoid", -(1.5 * owner.PRC), 4, 2);
    }
}

instance_destroy();
