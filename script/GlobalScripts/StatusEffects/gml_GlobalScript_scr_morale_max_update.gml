function scr_morale_max_update()
{
    if (!ai_is_on)
    {
        morale_max = 100;
        exit;
    }
    
    if (morale_k == 0)
    {
        morale_value = morale_value_default;
        exit;
    }
    
    var _morale_max = 100;
    var _owner = id;
    morale_max_debug = "";
    
    with (_owner)
    {
        if (HP < (max_hp * 0.25))
            _morale_max -= 30;
        else if (HP < (max_hp * 0.5))
            _morale_max -= 15;
        
        with (scr_instance_exists_in_list(3234))
        {
            if (stage == 2)
                _morale_max = _morale_max + (-15 + (2 * _owner.Tier));
        }
        
        var _target = target;
        
        if (instance_exists(_target))
        {
            if (object_is_ancestor(_target.object_index, o_unit))
            {
                if (_target.HP < (0.25 * _target.max_hp))
                    _morale_max += 30;
                else if (_target.HP < (0.5 * _target.max_hp))
                    _morale_max += 15;
            }
        }
        
        var _ally_array = scr_enemy_find_ally_target(true, false);
        var _count = array_length(_ally_array);
        
        for (var i = 0; i < _count; i++)
        {
            if (_ally_array[i].Tier > Tier)
                _morale_max += 15;
            else
                _morale_max += 5;
        }
        
        _target = target;
        
        if (state == "flee")
            _target = target_choosed;
        
        if (instance_exists(_target))
        {
            if (object_is_ancestor(_target.object_index, o_unit))
            {
                if (is_player(_target) && (scr_isMobAgred(id) || state == "flee"))
                {
                    var average_item_level = 0;
                    var average_item_count = 0;
                    
                    with (o_armor_basic_slot_parent)
                    {
                        with (children)
                        {
                            average_item_level += Tier;
                            average_item_count++;
                        }
                    }
                    
                    with (o_weapon_slot_parent)
                    {
                        with (children)
                        {
                            if (type == "shield")
                            {
                                average_item_level += Tier;
                                average_item_count++;
                            }
                        }
                    }
                    
                    if (average_item_count == 0)
                        average_item_level = 1;
                    else
                        average_item_level = math_round(average_item_level / average_item_count);
                    
                    var _diff = ((o_player.LVL / 6) + average_item_level) div 2;
                    
                    if (_diff > Tier)
                        _morale_max -= (20 * (_diff - Tier));
                    
                    with (_target)
                        _value = scr_wound_count();
                    
                    _morale_max += (_value * 10);
                    _value = 0;
                    
                    if (scr_instance_exists_in_list(6040, _target.buffs))
                        _value = 1;
                    else if (scr_instance_exists_in_list(6041, _target.buffs))
                        _value = 2;
                    else if (scr_instance_exists_in_list(6042, _target.buffs))
                        _value = 3;
                    
                    _morale_max += (_value * 10);
                    _value = 0;
                    
                    if (scr_instance_exists_in_list(6043, _target.buffs))
                        _value += 5;
                    
                    if (scr_instance_exists_in_list(5920, _target.buffs))
                        _value += 5;
                    
                    if (scr_instance_exists_in_list(5918, _target.buffs))
                        _value += 5;
                    
                    if (scr_instance_exists_in_list(5930, _target.buffs))
                        _value += 5;
                    
                    if (scr_instance_exists_in_list(5912, _target.buffs))
                        _value += 5;
                    
                    if (scr_instance_exists_in_list(5913, _target.buffs))
                        _value += 5;
                    
                    if (scr_instance_exists_in_list(5911, _target.buffs))
                        _value += 5;
                    
                    _morale_max += _value;
                }
            }
        }
        
        var _pain_level = 0;
        
        if (scr_instance_exists_in_list(6040, buffs))
            _pain_level = 1;
        else if (scr_instance_exists_in_list(6041, buffs))
            _pain_level = 2;
        else if (scr_instance_exists_in_list(6042, buffs))
            _pain_level = 3;
        
        _morale_max -= (_pain_level * 10);
        var _value = scr_wound_count();
        _morale_max -= (_value * 5);
        var _morale_max_recalc = morale_max;
        _morale_max = math_round(_morale_max);
        morale_max = clamp(_morale_max, 1, 100);
        
        if (morale_max_prev != morale_max)
        {
            if (morale_max_prev < morale_max)
            {
                var _diff = morale_max - morale_max_prev;
                scr_morale_add(_diff);
            }
            
            morale_max_prev = morale_max;
        }
        
        morale_value = min(morale_value, morale_max);
    }
}
