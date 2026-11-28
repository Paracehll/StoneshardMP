function scr_contract_catacombs_Cleansing(arg0 = "", arg1 = -4, arg2 = 1)
{
    if (arg0 == "init")
    {
        var xy = ds_map_find_value(arg1, "Dungeon_Coordinate");
        var _x = real(string_extract(xy, "/", 0));
        var _y = real(string_extract(xy, "/", 1));
        var _boss = scr_choose_miniboss_type(arg2, "Vampire");
        var _floor_count = scr_globaltile_dungeon_get("dungeon_amountFloors", _x, _y, 1);
        var _floor_is_clear_list = __dsDebuggerListCreate();
        
        repeat (_floor_count)
            ds_list_add(_floor_is_clear_list, 0);
        
        var _previous_floor_list = ds_map_find_value(arg1, "Floor_is_clear_list");
        
        if (!__is_undefined(_previous_floor_list))
        {
            _previous_floor_list = __dsDebuggerListDestroy(_previous_floor_list);
            ds_map_delete(arg1, "Floor_is_clear_list");
        }
        
        ds_map_add_list(arg1, "Floor_is_clear_list", _floor_is_clear_list);
        ds_map_replace(arg1, "Boss_Type", _boss);
        scr_contract_target_add(arg1, true, "Dungeon");
        scr_contract_target_add(arg1, true, "Clean");
        scr_contract_target_add(arg1, true, "Reward");
        return _boss;
    }
}
