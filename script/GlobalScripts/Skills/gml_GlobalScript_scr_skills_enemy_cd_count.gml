function scr_skills_enemy_cd_count(arg0 = id, arg1 = false)
{
    var _skill_count = 0;
    var _skill_current_check = global.__skill_current_check;
    var _skill_current = global.__skill_current;
    
    if (_skill_current_check && global.__skill_unit != arg0)
        _skill_current_check = false;
    
    with (arg0)
    {
        var _array_length = array_length(skill_id_name);
        
        for (var i = 0; i < _array_length; i++)
        {
            var _skill = skill_id_name[i];
            
            if (_skill_current_check)
            {
                if (_skill_current == _skill)
                    continue;
            }
            
            var _has_cd = scr_get_value_Dmap(_skill, "KD");
            
            if (arg1)
            {
                if (!_has_cd)
                    _skill_count++;
            }
            else if (_has_cd)
            {
                _skill_count++;
            }
        }
    }
    
    return _skill_count;
}

function scr_skills_target_cd_count(arg0 = id, arg1 = false)
{
    if (is_player(arg0))
    {
        var _result = 0;
        
        with (o_skill)
        {
            var _kd = scr_get_value_Dmap(skill, "KD");
            
            if (arg1)
            {
                if (!_kd)
                    _result++;
            }
            else if (_kd)
            {
                _result++;
            }
        }
        
        return _result;
    }
    else
    {
        return scr_skills_enemy_cd_count(arg0, arg1);
    }
    
    return 0;
}

function scr_unit_skill_cd(arg0, arg1, arg2)
{
    if (is_player(arg2))
    {
        var _result = false;
        
        with (o_skill)
        {
            if (_result)
                break;
            
            if (arg0 == name)
            {
                var _kd = scr_get_value_Dmap(skill, "KD");
                
                if (arg1)
                    _result = _kd;
                else
                    _result = !_kd;
            }
        }
        
        return _result;
    }
    else if (ds_map_exists(map_skills, arg0))
    {
        var _kd = scr_get_value_Dmap(arg0, "KD");
        
        if (arg1)
            return _kd;
        else
            return !_kd;
    }
    
    return false;
}
