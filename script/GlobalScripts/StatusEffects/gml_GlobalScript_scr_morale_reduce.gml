function scr_morale_reduce(arg0, arg1 = id, arg2 = false, arg3 = false)
{
    if (instance_exists(arg1))
    {
        var _new_value = floor(arg1.morale_k * 300 * (arg0 / arg1.morale_max));
        
        if (arg3)
            _new_value = 1000;
        
        arg0 *= (arg1.morale_factor / 100);
        
        if (arg2)
        {
            if (instance_exists(o_pass_skill_intimidation))
                arg0 *= 1.33;
        }
        
        if (scr_chance_value(_new_value))
        {
            arg1.morale_value -= math_round(arg0);
        }
        else
        {
        }
        
        arg1.morale_value = clamp(arg1.morale_value, 0, arg1.morale_max);
    }
}

function scr_morale_log(arg0, arg1 = id)
{
}

function scr_morale_debuff(arg0, arg1, arg2)
{
    if (live_call(arg0, arg1, arg2))
        return global.live_result;
    
    var _db_text = "(N/A)";
    var _from_player = false;
    
    if (instance_exists(arg2))
    {
        _db_text = "(" + object_get_name(arg2.object_index) + " объект дебафа)";
        _from_player = is_player(arg2.owner);
    }
    
    scr_morale_reduce(arg0, arg1, _from_player);
}

function scr_morale_hit(arg0, arg1, arg2 = false)
{
    if (live_call(arg0, arg1, arg2))
        return global.live_result;
    
    with (arg1)
    {
        if (object_is_ancestor(object_index, o_unit))
        {
            var _morale_value = -4;
            var _damage_value = (arg0 / max_hp) * 100;
            
            if (arg0 > (max_hp * 0.1))
            {
                if (is_last_damage_crit)
                {
                    is_last_damage_crit = false;
                    _morale_value = math_round(_damage_value * 2);
                    _morale_value = max(1, _morale_value);
                    scr_morale_reduce(_morale_value, arg1, arg2);
                }
                else
                {
                    _morale_value = math_round(_damage_value * 1);
                    _morale_value = max(1, _morale_value);
                    scr_morale_reduce(_morale_value, arg1, arg2);
                }
            }
        }
    }
}

function scr_morale_ally_death(arg0, arg1)
{
    if (live_call(arg0, arg1))
        return global.live_result;
    
    var _value = arg1.Tier / arg0.Tier;
    var _is_crit_death = arg1.is_crit_death || arg1.is_crit_magic_death;
    var _from_player = is_player(arg1.last_attacker);
    
    if (_is_crit_death)
        _value *= 50;
    else
        _value *= 25;
    
    _value = max(1, math_round(_value));
    scr_morale_reduce(_value, arg0, _from_player);
}

function scr_morale_ally_wound(arg0, arg1)
{
    if (live_call(arg0, arg1))
        return global.live_result;
    
    var _from_player = is_player(arg1.last_attacker);
    var _value = max(1, math_round(global.__temp_variable__));
    scr_morale_reduce(_value, arg0, _from_player);
}

function scr_morale_ally_flee(arg0, arg1)
{
    var _value = arg1.Tier / arg0.Tier;
    var _is_tier_larger = arg1.Tier > arg0.Tier;
    var _from_player = is_player(arg1.last_attacker);
    
    if (_is_tier_larger)
        _value *= 25;
    else
        _value *= 10;
    
    _value = max(1, math_round(_value));
    scr_morale_reduce(_value, arg0, _from_player);
}

function scr_morale_megalomania_bark(arg0)
{
    if (live_call(arg0))
        return global.live_result;
    
    if (!instance_exists(arg0))
        exit;
    
    var _player_level = scr_atr("LVL");
    var _tier = arg0.Tier;
    var _value = 15 * (_player_level / 6 / _tier);
    scr_morale_reduce(_value, arg0, true);
}
