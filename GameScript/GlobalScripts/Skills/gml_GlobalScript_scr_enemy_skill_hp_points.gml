function scr_enemy_skill_hp_points(arg0, arg1 = id, arg2 = true)
{
    with (arg1)
    {
        var _delta = max_hp - HP;
        
        if (arg2)
        {
            _delta = _delta / max_hp;
            _delta *= 100;
        }
        
        var _result = math_floor(_delta / arg0);
        return _result;
    }
    
    return 0;
}

function scr_enemy_skill_mp_points(arg0, arg1 = id, arg2 = true)
{
    with (arg1)
    {
        var _delta = max_mp - MP;
        
        if (arg2)
        {
            _delta = _delta / max_mp;
            _delta *= 100;
        }
        
        var _result = math_floor(_delta / arg0);
        return _result;
    }
    
    return 0;
}

function scr_enemy_skill_block_power_points(arg0, arg1 = id, arg2 = true)
{
    with (arg1)
    {
        var _Block_PowerMax = max(Block_PowerMax, 1);
        var _delta = _Block_PowerMax - Block_Power;
        
        if (arg2)
        {
            _delta = _delta / _Block_PowerMax;
            _delta *= 100;
        }
        
        var _result = math_floor(_delta / arg0);
        return _result;
    }
    
    return 0;
}
