function scr_bs_name(arg0)
{
    var key = arg0;
    
    if (!is_string(key) || key == "")
        return "";
    
    if (!variable_global_exists("enemy_name") || !scr_bs_is_map(global.enemy_name))
        return "";
    
    var found = ds_map_find_value(global.enemy_name, key);
    
    if (is_string(found) && found != "")
        return found;
    
    var suffixes = [" Torch", " Melee", " NH"];
    
    for (var i = 0; i < 3; i++)
    {
        var suf = suffixes[i];
        
        if (string_length(key) > string_length(suf) && string_ends_with(key, suf))
        {
            var baseKey = string_copy(key, 1, string_length(key) - string_length(suf));
            found = ds_map_find_value(global.enemy_name, baseKey);
            
            if (is_string(found) && found != "")
                return found;
        }
    }
    
    return "";
}
