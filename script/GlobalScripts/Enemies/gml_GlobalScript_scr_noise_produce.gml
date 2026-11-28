function scr_noise_produce(arg0, arg1, arg2, arg3)
{
    if (variable_global_exists("__smh_scr_noise_produce"))
    {
        if (global.__smh_scr_noise_produce)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_noise_produce", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg3 == undefined)
        arg3 = id;
    
    var _noise_x = arg1;
    var _noise_y = arg2;
    arg0 = math_round(arg0);
    
    if (arg0 == 0)
        exit;
    
    var _noise_faction_check = global.__noise_faction_key != "Any";
    
    with (o_enemy)
    {
        if (point_distance(grid_x, grid_y, _noise_x, _noise_y) < (arg0 * 1.5))
        {
            if (_noise_faction_check)
            {
                var _faction_validate = faction_key == global.__noise_faction_key;
                var _subfaction_validate = subfaction_key == global.__noise_faction_key;
                
                if (!_faction_validate && !_subfaction_validate)
                    continue;
            }
            
            if (hear_value == 0)
            {
            }
            else
            {
                if (hear_value != 1)
                    arg0 = math_round(arg0 * hear_value);
                
                var _is_hear = scr_noise_is_hear(grid_x, grid_y, _noise_x, _noise_y, arg0, 3);
                
                if (_is_hear)
                {
                    is_noise_hearing = true;
                    noise_x = _noise_x;
                    noise_y = _noise_y;
                    noise_duration = arg0;
                    noise_source = arg3;
                    
                    if (object_is_ancestor(object_index, o_bird_parent))
                    {
                        var _allow = true;
                        
                        with (arg3)
                        {
                            if (visible && object_is_ancestor(object_index, o_bird_parent))
                                _allow = false;
                        }
                        
                        if (_allow)
                        {
                            if (!is_flying)
                            {
                                direction = point_direction((arg1 * 26) + 13, (arg2 * 26) + 13, x, y);
                                event_user(1);
                            }
                        }
                    }
                }
            }
        }
    }
    
    with (o_noise_receiver)
    {
        if (!instance_exists(owner))
            continue;
        
        var _is_hear = false;
        var _x = owner.x div 26;
        var _y = owner.y div 26;
        
        if (point_distance(_x, _y, _noise_x, _noise_y) < (arg0 * 1.5))
        {
            if (_noise_faction_check)
            {
                var _faction_validate = faction_key == global.__noise_faction_key;
                var _subfaction_validate = subfaction_key == global.__noise_faction_key;
                
                if (!_faction_validate && !_subfaction_validate)
                    continue;
            }
            
            if (hear_value == 0)
            {
            }
            else
            {
                if (hear_value != 1)
                    arg0 = math_round(arg0 * hear_value);
                
                _is_hear = scr_noise_is_hear(_noise_x, _noise_y, _x, _y, arg0, 3);
                
                if (_is_hear)
                {
                    is_noise_hearing = true;
                    noise_x = _noise_x;
                    noise_y = _noise_y;
                    noise_duration = arg0;
                    noise_source = arg3;
                    
                    if (variable_instance_exists(owner, "fromNoiseReceiver"))
                        owner.fromNoiseReceiver(arg0);
                }
            }
        }
    }
}

global.__noise_faction_key = "Any";

function scr_noise_faction_set(arg0)
{
    global.__noise_faction_key = arg0;
}

function scr_noise_faction_reset()
{
    global.__noise_faction_key = "Any";
}

function scr_noise_moving()
{
    var _value = 2;
    
    with (o_inv_boots)
    {
        with (children)
        {
            if (!equipped)
                break;
            
            var _class = ds_map_find_value(data, "Armor_Type");
            
            if (_class == "Medium")
                _value = 5;
            else if (_class == "Heavy")
                _value = 7;
        }
    }
    
    return _value;
}

function scr_noise_attack(arg0 = -4)
{
    var _value = 10;
    var _weapon_factor = 0;
    
    if (instance_exists(arg0))
    {
        with (arg0)
        {
            if (equipped)
            {
                switch (type)
                {
                    case "sword":
                        _weapon_factor = 1;
                        break;
                    
                    case "axe":
                        _weapon_factor = 1;
                        break;
                    
                    case "mace":
                        _weapon_factor = 1;
                        break;
                    
                    case "dagger":
                        _weapon_factor = 0.6;
                        break;
                    
                    case "2hStaff":
                        _weapon_factor = 0.8;
                        break;
                    
                    case "spear":
                        _weapon_factor = 1;
                        break;
                    
                    case "2hsword":
                        _weapon_factor = 1.2;
                        break;
                    
                    case "2haxe":
                        _weapon_factor = 1.2;
                        break;
                    
                    case "2hmace":
                        _weapon_factor = 1.2;
                        break;
                    
                    case "bow":
                        _weapon_factor = 0.3;
                        break;
                    
                    case "crossbow":
                        _weapon_factor = 0.3;
                        break;
                }
            }
        }
    }
    
    return _value * _weapon_factor;
}

function scr_noise_crossbow_reload()
{
    return 6;
}

function scr_noise_hit(arg0, arg1)
{
    var _weapon_factor = 1;
    var _armor_factor = 6;
    
    with (arg0)
    {
        with (children)
        {
            var _class = ds_map_find_value(data, "Armor_Type");
            
            if (_class == "Medium")
                _armor_factor = 8;
            else if (_class == "Heavy")
                _armor_factor = 10;
        }
    }
    
    switch (arg1)
    {
        case "sword":
            _weapon_factor = 1;
            break;
        
        case "axe":
            _weapon_factor = 1;
            break;
        
        case "mace":
            _weapon_factor = 1;
            break;
        
        case "dagger":
            _weapon_factor = 0.6;
            break;
        
        case "2hStaff":
            _weapon_factor = 0.8;
            break;
        
        case "spear":
            _weapon_factor = 1;
            break;
        
        case "2hsword":
            _weapon_factor = 1.2;
            break;
        
        case "2haxe":
            _weapon_factor = 1.2;
            break;
        
        case "2hmace":
            _weapon_factor = 1.2;
            break;
        
        case "bow":
            _weapon_factor = 0.3;
            break;
        
        case "crossbow":
            _weapon_factor = 0.3;
            break;
        
        case "fangs":
            _weapon_factor = 0.8;
            break;
        
        case "claws":
            _weapon_factor = 0.8;
            break;
        
        case "antlers":
            _weapon_factor = 0.8;
            break;
    }
    
    return _armor_factor * _weapon_factor;
}

function scr_noise_food()
{
    return 3;
}

function scr_noise_debuff(arg0)
{
    switch (arg0)
    {
        case 5951:
            return 16;
            break;
        
        case 5915:
            return 12;
            break;
    }
    
    return 0;
}

function scr_noise_throw(arg0)
{
    var _value = 3;
    
    with (arg0)
    {
        var _weight = Weight;
        var _material = Material;
        
        if (_weight == "Very Light")
            _value = 3;
        else if (_weight == "Light")
            _value = 5;
        else if (_weight == "Medium")
            _value = 7;
        else if (_weight == "Heavy")
            _value = 9;
        
        if (_material == "pottery" || _material == "glass")
            _value += 13;
    }
    
    return _value;
}

function scr_noise_door()
{
    return 4;
}

function scr_noise_broke_stuff(arg0)
{
    var _value = 16;
    
    with (arg0)
    {
        var _material = "wood";
        
        if (variable_instance_exists(id, "Noise_Material"))
            _material = Noise_Material;
        else
            __show_debug_message("Object " + string(object_get_name(object_index)) + " does not have Noise_Material");
        
        if (_material == "wood")
            _value = 16;
        else if (_material == "stone")
            _value = 18;
    }
    
    return _value;
}

function scr_noise_container(arg0)
{
    var _value = 4;
    
    with (arg0)
    {
        if (object_is_ancestor(arg0.object_index, c_container))
        {
            if (arg0.is_tomb)
                _value = 10;
        }
    }
    
    return _value;
}

function scr_noise_spell_cast(arg0 = 10)
{
    return arg0;
}

function scr_noise_shout()
{
    return 10;
}

function scr_noise_trap()
{
    if (object_is(object_index, 7938))
        return 36;
    
    return 10;
}

function scr_noise_AOE(arg0)
{
    if (!instance_exists(arg0))
        return 0;
    
    var _value = 0;
    var _obj = arg0.object_index;
    
    switch (_obj)
    {
        case 5473:
            _value = 14;
            break;
        
        case 5416:
            _value = 12;
            break;
        
        case 1827:
            _value = 8;
            break;
        
        case 5415:
            _value = 10;
            break;
        
        case 5465:
            _value = 18;
            break;
    }
    
    return _value;
}

function scr_noise_enemy_cast(arg0 = 10)
{
    return arg0;
}
