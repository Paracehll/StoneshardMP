function scr_shoot_target_miss(arg0, arg1, arg2 = undefined, arg3 = true)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        return arg0;
    
    var _finalChance = scr_shoot_target_miss_chance(arg0, arg1, arg2, arg3);
    
    if (_finalChance != -9999)
    {
        var _isHit = scr_chance_value(_finalChance);
        
        if (_isHit)
        {
            with (arg1)
                attack_result = "hit";
        }
        else
        {
            if (object_is(object_index, 5291) && is_missile)
            {
                if (scr_actionsLogVisible(arg1))
                    scr_actionsLog("missileMiss", [scr_actionsLogGetName(id)]);
            }
            
            with (arg1)
            {
                attack_result = "miss";
                
                with (arg0)
                {
                    if (is_player())
                        scr_characterStatsUpdateAdd("dodges", 1);
                }
                
                if (is_player())
                    scr_characterStatsUpdateAdd("misses", 1);
                
                if (arg3)
                    scr_skill_call_passive(494, arg0, id);
            }
        }
        
        if (!_isHit)
        {
            var _target_x = arg0.x;
            var _target_y = arg0.y;
            var _projectileTarget = scr_projectile_target(_target_x, _target_y, arg0, true, arg1.id);
            var _dir = point_direction(x, y, _target_x, _target_y);
            
            if (_projectileTarget == -4)
            {
                var _lenSide = -26;
                var _nearCellValidate = true;
                var _x = _target_x + lengthdir_x(_lenSide, _dir);
                var _y = _target_y + lengthdir_y(_lenSide, _dir);
                
                if (!__shoot_target_miss_cell_validate(arg1, _x, _y))
                {
                    _x = _target_x + lengthdir_x(-_lenSide, _dir);
                    _y = _target_y + lengthdir_y(-_lenSide, _dir);
                }
                
                if (!__shoot_target_miss_cell_validate(arg1, _x, _y))
                {
                    _nearCellValidate = false;
                    
                    for (var i = -1; i <= 1; i++)
                    {
                        for (var j = -1; j <= 1; j++)
                        {
                            if (i == 0 || j == 0)
                                continue;
                            
                            _x = _target_x + (i * 26);
                            _y = _target_y + (j * 26);
                            
                            if (__shoot_target_miss_cell_validate(arg1, _x, _y))
                            {
                                _nearCellValidate = true;
                                break;
                            }
                        }
                        
                        if (_nearCellValidate)
                            break;
                    }
                }
                
                if (!_nearCellValidate)
                {
                    _x = _target_x;
                    _y = _target_y;
                }
                
                return scr_attack_tile_get_back_target(_x, _y);
            }
            
            return _projectileTarget;
        }
    }
    
    return arg0;
}

function __shoot_target_miss_cell_validate(arg0, arg1, arg2)
{
    if (live_call(arg0, arg1, arg2))
        return global.live_result;
    
    if (scr_check_tile_target(arg1, arg2) == arg0.id)
        return false;
    
    if (scr_projectile_have_barriers(arg0.x, arg0.y, arg1, arg2))
        return false;
    
    return true;
}

function scr_shoot_target_miss_OLD(arg0, arg1, arg2 = undefined, arg3 = true)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        return arg0;
    
    if (__is_undefined(arg2))
        arg2 = Hit_Chance;
    
    var _instances = scr_projectile_scan_tiles(arg0.x, arg0.y, arg1.id);
    var _penaltyChance = 0;
    var _isPlayer = is_player(arg1);
    var _accuracy_penalty = 2;
    var _isPassiveActivated = false;
    var _isBow = false;
    
    if (scr_passive_skill_is_open(6496, id))
    {
        _accuracy_penalty = 1;
        _isPassiveActivated = true;
    }
    
    var _length = array_length(_instances);
    
    for (var i = 0; i < _length; i++)
    {
        var _instance = _instances[i];
        
        if (variable_instance_exists(_instance, "size"))
        {
            if (_instance == arg0)
                break;
            
            if (_instance.size == "small")
                _penaltyChance += (15 - (_isPassiveActivated * 5));
            
            if (_instance.size == "medium")
                _penaltyChance += (30 - (_isPassiveActivated * 10));
            
            if (_instance.size == "large" || _instance.size == "giant")
                _penaltyChance += 100;
            
            if (_penaltyChance >= 100)
                break;
        }
    }
    
    if (scr_can_be_broken(arg0) && !scr_projectile_have_barriers(arg1.x, arg1.y, arg0.x, arg0.y))
    {
        if (_isPlayer)
        {
            _isBow = scr_is_weapon_type_any_hand("bow");
        }
        else
        {
            with (arg1)
            {
                if (is_shoot && !isCrossbowmanEnemy)
                    _isBow = true;
            }
        }
        
        var RngTile = scr_tile_distance(arg1, arg0);
        var Rng = arg1.range;
        var RngPen = 0;
        
        if (RngTile > 2)
        {
            RngPen = _accuracy_penalty * (RngTile - (Rng * 0.5));
        }
        else if (_isBow && arg3)
        {
            if (RngTile == 2)
                RngPen = _isPassiveActivated ? 15 : 25;
            else if (RngTile == 1)
                RngPen = _isPassiveActivated ? 35 : 50;
        }
        
        if (arg3 && _isPassiveActivated && arg1.isSlingman)
            arg2 += max(0, 30 - RngTile - 5);
        
        var _isHit = scr_chance_value(arg2 - (arg0.EVS / 2) - _penaltyChance - RngPen);
        
        if (_isHit)
        {
            with (arg1)
                attack_result = "hit";
        }
        else
        {
            if (object_is(object_index, 5291) && is_missile)
            {
                if (scr_actionsLogVisible(arg1))
                    scr_actionsLog("missileMiss", [scr_actionsLogGetName(id)]);
            }
            
            with (arg1)
            {
                attack_result = "miss";
                
                with (arg0)
                {
                    if (is_player())
                        scr_characterStatsUpdateAdd("dodges", 1);
                }
                
                if (is_player())
                    scr_characterStatsUpdateAdd("misses", 1);
                
                if (arg3)
                    scr_skill_call_passive(494, arg0, id);
            }
        }
        
        if (!_isHit)
        {
            var _target_x = arg0.x;
            var _target_y = arg0.y;
            var _projectileTarget = scr_projectile_target(_target_x, _target_y, arg0, true, arg1.id);
            var _dir = point_direction(x, y, _target_x, _target_y);
            
            if (_projectileTarget == -4)
            {
                var _lenSide = -26;
                var _nearCellValidate = true;
                var _x = _target_x + lengthdir_x(_lenSide, _dir);
                var _y = _target_y + lengthdir_y(_lenSide, _dir);
                
                if (!__shoot_target_miss_cell_validate(arg1, _x, _y))
                {
                    _x = _target_x + lengthdir_x(-_lenSide, _dir);
                    _y = _target_y + lengthdir_y(-_lenSide, _dir);
                }
                
                if (!__shoot_target_miss_cell_validate(arg1, _x, _y))
                {
                    _nearCellValidate = false;
                    
                    for (var i = -1; i <= 1; i++)
                    {
                        for (var j = -1; j <= 1; j++)
                        {
                            if (i == 0 || j == 0)
                                continue;
                            
                            _x = _target_x + (i * 26);
                            _y = _target_y + (j * 26);
                            
                            if (__shoot_target_miss_cell_validate(arg1, _x, _y))
                            {
                                _nearCellValidate = true;
                                break;
                            }
                        }
                        
                        if (_nearCellValidate)
                            break;
                    }
                }
                
                if (!_nearCellValidate)
                {
                    _x = _target_x;
                    _y = _target_y;
                }
                
                return scr_attack_tile_get_back_target(_x, _y);
            }
            
            return _projectileTarget;
        }
    }
    
    return arg0;
}
