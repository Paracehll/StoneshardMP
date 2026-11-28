function scr_weapon_prefix_generation()
{
    var _key = argument[0];
    var _slot = argument[1];
    var _prefix = argument[2];
    var _quality = argument[3];
    ds_map_add(slotmap, _key, _slot);
    
    if (_prefix == 1)
        ds_map_add(common, _key, _key);
    else
        ds_map_add(rare, _key, _key);
    
    ds_map_add(effect, _key, _quality);
}
