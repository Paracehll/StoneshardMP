scr_skills_check_simple_targets();

if (instance_exists(target))
{
    var _isUnitTarget = instance_is(target, 3804);
    
    if (!_isUnitTarget || !scr_instance_exists_in_list(259, target.buffs))
    {
        var _isBlock = is_missile && _isUnitTarget && scr_attack_shot_block_chance(target);
        damage_done = scr_skill_damage(target, true, true, "NA", _isBlock);
        
        if (damage_done == 0 && _isBlock)
            is_full_block = true;
        
        if (is_missile)
        {
            var _target = target;
            
            with (o_b_defence_stance)
            {
                if (target.id == _target)
                {
                    event_user(3);
                    break;
                }
            }
            
            with (o_pass_skill_last_bastion)
            {
                if (is_open && owner.id == _target)
                {
                    event_user(4);
                    break;
                }
            }
            
            if (_isBlock)
            {
                with (o_pass_skill_ultimate_resilience)
                {
                    if (is_open && owner.id == _target)
                    {
                        attack_result = "block";
                        damage = other.damage_done;
                        event_user(4);
                        break;
                    }
                }
            }
        }
    }
    else
    {
        is_shield_block = true;
        damage_done = 0;
        scr_skill_call_buff(259, target, "absorb");
    }
}
