function scr_contract_item_init()
{
    ds_map_replace(data, "is_quest_item", true);
    
    if (__is_undefined(ds_map_find_value(data, "contract_map")))
    {
        ds_map_set(data, "contract_map", scr_globaltile_dungeon_get("contract_map"));
        ds_map_set(data, "dungeon_location", scr_globaltile_get_tile_tag());
    }
}
