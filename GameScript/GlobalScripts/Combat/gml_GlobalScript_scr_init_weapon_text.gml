function scr_init_weapon_text()
{
    var atr = ds_map_find_value(global.attribute, argument[0]);
    
    if (__is_undefined(atr))
        atr = argument[0] + " not found";
    
    ds_map_add(global.full_atr, argument[0], atr);
}
