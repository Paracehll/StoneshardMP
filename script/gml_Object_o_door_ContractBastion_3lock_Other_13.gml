if (is_lock)
{
    is_lock--;
    image_speed = 1;
    var _contract_index = scr_globaltile_dungeon_get("contract_map");
    
    if (_contract_index != -4)
    {
        var _contract_map = scr_contract_get_map(_contract_index);
        
        if (!__is_undefined(_contract_map))
            ds_map_accumulate(_contract_map, "target_has_saved", 1);
    }
    
    scr_notify("Delete_Stuff");
    
    with (o_inv_key_warehouse)
    {
        ds_map_replace(data, "is_quest_item", false);
        instance_destroy();
        break;
    }
}
else
{
    event_inherited();
}
