if (!instance_exists(owner))
    exit;

var _can_use = false;

if (is_player(owner))
{
    owner = o_player.id;
    
    if (scr_is_weapon_type_any_hand("spear"))
        _can_use = true;
}
else if (target == owner.target)
{
    _can_use = true;
}

if (instance_exists(target))
{
    if (!target.is_player_enemy)
    {
        _can_use = false;
    }
    else if (!scr_instance_exists_in_list(6189, target.buffs))
    {
        for (var j = 0; j < array_length(target_array); j++)
        {
            if (target == target_array[j])
            {
                _can_use = false;
                break;
            }
        }
    }
}
else
{
    _can_use = false;
}

if (_can_use)
{
    if (target != owner && !target.is_neutral)
    {
        array_push(target_array, target);
        var _mp = math_round(-5 + owner.WIL);
        var _hit;
        
        with (owner)
        {
            _hit = scr_skill_attack("spear");
            scr_atr_calc_combat();
            scr_hit_deformation(other.target);
            
            if (_hit)
                scr_restore_mp(id, (_mp * max_mp) / 100, scr_actionsLogGetName(other.id));
        }
        
        with (target)
        {
            if (_hit && other.owner.is_deal_damage)
                scr_temp_incr_atr("Knockback_Resistance", -20, 3, id, id, false, true);
            
            if (state != "attack" && is_player(other.owner))
            {
                scr_stateAttackAbs(true);
                skip_turn = false;
            }
        }
    }
}
