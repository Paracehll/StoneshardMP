function scr_consum_use(arg0 = -1, arg1 = 5376, arg2 = "")
{
    if (!instance_exists(arg1))
        return 0;
    
    if (object_is_ancestor(object_index, o_inv_recipes))
        return 0;
    
    var _attribute_data = __dsDebuggerMapCreate();
    var _object_index = object_index;
    var _is_player = is_player(arg1);
    
    if (arg0 == -1)
    {
        ds_map_copy(_attribute_data, attributes_data);
        arg2 = idName;
        arg0 = data;
    }
    else
    {
        if (arg2 == "")
            arg2 = ds_map_find_value(arg0, "idName");
        
        ds_map_copy(_attribute_data, ds_map_find_value(global.consum_stat_data, arg2));
        _object_index = __asset_get_index("o_inv_" + arg2);
    }
    
    var _key = ds_map_find_first(arg0);
    var _size = ds_map_size(arg0);
    
    repeat (_size)
    {
        if (!__is_undefined(ds_map_find_value(global.attribute, _key)))
        {
            var _value = ds_map_find_value(arg0, _key);
            
            if (is_real(_value))
            {
                var _existing_value = ds_map_find_value(_attribute_data, _key);
                
                if (__is_undefined(_existing_value))
                    ds_map_add(_attribute_data, _key, _value);
                else if (is_real(_existing_value))
                    ds_map_replace(_attribute_data, _key, _value + _existing_value);
            }
        }
        
        _key = ds_map_find_next(arg0, _key);
    }
    
    _key = ds_map_find_first(_attribute_data);
    _size = ds_map_size(_attribute_data);
    
    repeat (_size)
    {
        var _atr = _key;
        var _value = ds_map_find_value(_attribute_data, _key);
        
        if (!is_real(_value))
        {
            _key = ds_map_find_next(_attribute_data, _key);
        }
        else
        {
            switch (_atr)
            {
                case "Hunger":
                    if (!_is_player)
                        break;
                    
                    var _stage = 1;
                    var _recipeDataMap = ds_map_find_value(global.recipes_food_data, arg2);
                    
                    if (!__is_undefined(_recipeDataMap))
                    {
                        var _satiety_value = ds_map_find_value(_recipeDataMap, "SATIETY");
                        
                        if (_satiety_value == "V")
                            _stage = 2;
                    }
                    
                    scr_hunger_incr(_value, _stage);
                    break;
                
                case "Intoxication":
                    scr_intoxication_change(_value);
                    scr_intoxication_check();
                    break;
                
                case "Pain":
                    if (_is_player)
                        scr_pain_change(5376, _value);
                    
                    break;
                
                case "Thirsty":
                    if (_is_player)
                        scr_atr_incr(_atr, _value);
                    
                    break;
                
                case "Immunity":
                    if (!_is_player)
                        break;
                    
                    scr_immunity_change(_value);
                    break;
                
                case "SanitySituational":
                    if (!_is_player)
                        break;
                    
                    scr_psy_change("SanitySituational", _value, "consum_sanity_sit");
                    break;
                
                case "MoraleSituational":
                    if (!_is_player)
                        break;
                    
                    scr_psy_change("MoraleSituational", _value, "consum_morale_sit");
                    scr_psy_pessimism_delay(_value);
                    break;
                
                case "MoraleDiet":
                    if (!_is_player)
                        break;
                    
                    var _food_type = object_get_name(_object_index);
                    var _diet_penalty = scr_psy_diet_penalty_get(_food_type);
                    scr_psy_change("MoraleDiet", _value, "consum_morale_diet(penalty:" + string(_diet_penalty) + ")");
                    scr_psy_pessimism_delay(_value);
                    break;
                
                case "max_mp_res":
                    scr_restore_mp(arg1, (arg1.max_mp * _value) / 100, scr_consum_get_name(arg2));
                    break;
                
                case "max_hp_res":
                    if (_value < 0)
                        scr_pure_damage(id, arg1, (-arg1.max_hp * _value) / 100);
                    else
                        scr_restore_hp(arg1, (arg1.max_hp * _value) / 100, scr_consum_get_name(arg2));
                    
                    break;
                
                case "Condition":
                    break;
                
                case "Fatigue":
                    if (!_is_player)
                        break;
                    
                    scr_fatigue_change(_value, true);
                    break;
                
                case "Poisoning_Chance":
                    if (scr_chance_value(_value))
                    {
                        var _duration = ds_map_find_value_ext(_attribute_data, "Poisoning_Duration", 20);
                        scr_effect_create(5911, _duration, arg1, arg1);
                    }
                    
                    break;
                
                case "Nausea_Chance":
                    if (scr_chance_value(_value))
                        scr_effect_create(5915, 1, arg1, arg1);
                    
                    break;
                
                default:
                    if (!__is_undefined(ds_map_find_value(global.attribute, _atr)))
                    {
                        var dur = ds_map_find_value(arg0, "Effects_Duration");
                        
                        if (!__is_undefined(dur) && dur > 0 && _value != 0)
                        {
                            var _stacks = max(ds_map_find_value_ext(_attribute_data, "Stacks", 1), 1);
                            scr_temp_effect_update(_object_index, arg1, _atr, _value, dur, _stacks);
                        }
                    }
            }
            
            _key = ds_map_find_next(_attribute_data, _key);
        }
    }
    
    _attribute_data = __dsDebuggerMapDestroy(_attribute_data);
}
