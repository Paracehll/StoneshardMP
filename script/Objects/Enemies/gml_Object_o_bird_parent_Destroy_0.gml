if (scr_instance_exists_in_list(92))
{
    var _loot = __asset_get_index(object_get_name(loot_corpse) + "_rot");
    
    if (_loot >= 0)
        loot_corpse = _loot;
}

event_inherited();
