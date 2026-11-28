event_inherited();

if (!object_is_ancestor(object_index, o_loot))
{
    if (__is_undefined(ds_map_find_value(data, "contract_map")))
    {
        var _contract_index = scr_globaltile_dungeon_get("contract_map");
        
        if (_contract_index != -4)
        {
            var _contract_map = scr_contract_get_map(_contract_index);
            
            if (!__is_undefined(_contract_map))
                ds_map_replace(_contract_map, "target_has_saved", 0);
        }
    }
    
    scr_contract_item_init();
}
