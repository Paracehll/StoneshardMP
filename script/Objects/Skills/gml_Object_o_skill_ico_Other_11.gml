if (is_lock && tier_to_open != -4 && !scr_skill_branch_can_study(tier_to_open))
{
    if (level_to_open != 0)
    {
        var _level = scr_atr("LVL");
        
        if (_level >= level_to_open)
            is_lock = false;
        
        level_left = max(0, level_to_open - _level);
    }
    
    if (attributes_value_to_open != 0)
    {
        var _attributes_points = 0;
        var _default_value = 10;
        var _array_length = array_length(attributes_names_to_open);
        
        for (var i = 0; i < _array_length; i++)
        {
            var _attribute = variable_instance_get_ext(5376, attributes_names_to_open[i], undefined);
            
            if (__is_undefined(_attribute))
            {
                __show_debug_message("[!] o_skill_ico event user 1 player's attribute not found: " + string(attributes_names_to_open[i]));
                _attribute = 0;
            }
            
            _attributes_points += (_attribute - _default_value);
        }
        
        if (_attributes_points >= attributes_value_to_open)
            is_lock = false;
        
        attributes_left = max(0, attributes_value_to_open - _attributes_points);
    }
}
