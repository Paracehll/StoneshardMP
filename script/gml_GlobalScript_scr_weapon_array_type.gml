function scr_weapon_array_type(arg0 = data)
{
    if (instance_exists(o_controller))
    {
        if (ds_map_find_value(arg0, "Metatype") == "Weapon")
            return global.weapons_csv;
        
        if (ds_map_find_value(arg0, "Metatype") == "Armor")
            return global.armor_csv;
    }
    else
    {
        return "";
    }
}
