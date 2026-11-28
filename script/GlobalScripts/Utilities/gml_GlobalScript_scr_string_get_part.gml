function scr_string_get_part()
{
    var str = argument[0];
    
    if (__is_undefined(str))
        return "N/A";
    
    if (global.language == 2)
        return str;
    
    if (string_count("/", str) == 0)
        return str;
    
    var weap_tag = ds_map_find_value(data, "idName");
    
    if (__is_undefined(weap_tag))
        return str;
    
    var genus;
    
    if (ds_map_find_value(data, "Metatype") == "Weapon")
        genus = ds_map_find_value(global.weapon_pronoun, weap_tag);
    else
        genus = ds_map_find_value(global.armor_pronoun, weap_tag);
    
    var index = 0;
    
    if (argument_count > 1)
    {
        var gender = ds_map_find_value(global.weapon_type_gender, type);
        
        if (gender == "She")
            index = 1;
        else if (gender == "It")
            index = 2;
        else if (gender == "They")
            index = 3;
    }
    else if (genus == "She")
    {
        index = 1;
    }
    else if (genus == "It")
    {
        index = 2;
    }
    else if (genus == "They")
    {
        index = 3;
    }
    
    str = string_extract(str, " / ", index);
    return str;
}
