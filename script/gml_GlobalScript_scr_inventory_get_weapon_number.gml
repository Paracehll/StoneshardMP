function scr_inventory_get_weapon_number(arg0)
{
    ds_map_add(data, "idName", arg0);
    
    if (__is_undefined(scr_weapon_array_get_simple("class", arg0)))
        ds_map_add(data, "Metatype", "Weapon");
    else
        ds_map_add(data, "Metatype", "Armor");
}
