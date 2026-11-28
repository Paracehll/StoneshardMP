function scr_bs_skill_name(arg0)
{
    var key = string(arg0);
    
    if (variable_global_exists("skill_name_text") && scr_bs_is_map(global.skill_name_text))
    {
        var txt = ds_map_find_value(global.skill_name_text, key);
        
        if (is_string(txt) && txt != "")
            return txt;
    }
    
    return scr_bs_title(string_replace_all(key, "_", " "));
}
