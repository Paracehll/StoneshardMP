function scr_shoot_target_miss_chance(arg0, arg1, arg2 = undefined, arg3 = true)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        return 0;
    
    if (__is_undefined(arg2))
        arg2 = Hit_Chance;
    
    var _is_night_vision = false;
    
    with (arg1)
    {
        if (variable_instance_exists(id, "night_vision") && night_vision)
            _is_night_vision = true;
    }
    
    with (arg0)
    {
        with (scr_instance_exists_in_list(3234))
        {
            if (is_hit_chance && !_is_night_vision)
                arg2 += -5;
        }
    }
    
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
        var RngPen = 0;
        
        if (RngTile > 2)
        {
            RngPen = _accuracy_penalty * RngTile;
        }
        else if (_isBow && arg3)
        {
            if (RngTile == 2)
                RngPen = _isPassiveActivated ? 15 : 25;
            else if (RngTile == 1)
                RngPen = _isPassiveActivated ? 35 : 50;
        }
        
        if (arg3 && _isPassiveActivated && arg1.isSlingman)
            arg2 += max(0, 30 - (RngTile * 5));
        
        return arg2 - (arg0.EVS / 2) - _penaltyChance - RngPen;
    }
    
    return -9999;
}
