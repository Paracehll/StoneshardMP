function ctr_SkillPoint(arg0, arg1, arg2, arg3) : ctr_SkillConnection(arg0, arg2, arg3) constructor
{
    static update = function()
    {
        if (!active && checkConnected(pointsArray) && checkConnected(linesArray))
        {
            var _skillState = getSkillState(skill);
            
            if (_skillState == 2)
            {
                var _effectExists = false;
                
                with (o_skill_ico_open_effect)
                {
                    if (owner == other.skill)
                    {
                        _effectExists = true;
                        break;
                    }
                }
                
                if (!_effectExists)
                    active = true;
            }
            else if (_skillState != 0 && _skillState != 1)
            {
                setSkillState(skill, 1);
            }
        }
    };
    
    static progressSkip = function()
    {
        var _skillState = getSkillState(skill);
        
        if (_skillState == 2)
            active = true;
    };
    
    static setSkillState = function(arg0, arg1)
    {
        with (arg0)
        {
            if (is_enemy_skill)
                continue;
            
            if (arg1 == 0)
            {
                is_lock = true;
            }
            else if (arg1 == 1)
            {
                can_learn = true;
            }
            else if (arg1 == 2)
            {
                is_open = true;
                can_learn = true;
            }
        }
    };
    
    static getSkillState = function(arg0)
    {
        var _state = -1;
        
        with (arg0)
        {
            if (is_enemy_skill)
                continue;
            
            if (is_lock)
                _state = 0;
            else if (is_open)
                _state = 2;
            else if (can_learn)
                _state = 1;
        }
        
        return _state;
    };
    
    with (arg0)
    {
        array_push(pointsArray, other);
        pointsArrayLength++;
    }
    
    skill = -4;
    
    with (arg1)
    {
        if (!is_enemy_skill)
        {
            other.skill = id;
            break;
        }
    }
    
    scr_guiLayoutOffsetUpdate(skill, offsetX, offsetY);
}
