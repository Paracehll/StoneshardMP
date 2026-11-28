function scr_skill_extra_validate_parse(arg0)
{
    var _count = array_length(arg0);
    
    for (var i = 1; i < _count; i++)
    {
        var _name = arg0[i][0];
        
        if (string_length(_name) > 0 && !string_starts_with(_name, "//"))
        {
            if (!ds_map_exists(global.skill_extra_validate_map, _name))
                ds_map_set(global.skill_extra_validate_map, _name, []);
            
            var _val_array = ds_map_find_value(global.skill_extra_validate_map, _name);
            var _validators = string_split(arg0[i][12], " ", false);
            var _validator_count = array_length(_validators);
            
            for (var j = 0; j < _validator_count; j++)
            {
                var _validator = _validators[j];
                
                if (is_string(_validator))
                {
                    if (string_length(_validator) == 0)
                    {
                    }
                    else
                    {
                        var _func = __asset_get_index(_validator);
                        
                        if (_func == -1)
                        {
                            if (!ds_map_exists(global.skill_extra_validate_synon, _validator))
                                show_debug_message("[ExtraSkillValidate] There is no synonym for '" + string(_validator) + "'");
                            
                            _validator = ds_map_find_value(global.skill_extra_validate_synon, _validator);
                        }
                        
                        array_push(_val_array, _validator);
                    }
                }
            }
        }
    }
}
