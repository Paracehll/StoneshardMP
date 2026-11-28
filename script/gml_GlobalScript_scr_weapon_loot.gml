function scr_weapon_loot(arg0, arg1, arg2, arg3, arg4 = -4, arg5 = "dynamic", arg6 = "drop", arg7 = "default", arg8 = true)
{
    var checkSpecialPool = arg4 == UnknownEnum.Value_6 && arg5 == "dynamic";
    
    if (checkSpecialPool && ds_list_find_index(scr_atr("specialItemsPool"), arg0) != -1)
        return -4;
    
    var place_x = scr_round_cell(arg1) + 13;
    var place_y = scr_round_cell(arg2) + 13;
    
    if (scr_inventory_check_weapon_number(arg0))
    {
        if (scr_chance_value(arg3, 1))
        {
            with (scr_loot_drop(place_x, place_y, 4103, true, arg5, arg6, arg7))
            {
                scr_inventory_get_weapon_number(arg0);
                sprite_index = scr_item_get_asset(arg0, "loot_sprite");
                
                if (arg4 != -4)
                    determined_quality = arg4;
                
                if (arg8)
                    event_user(1);
                
                if (checkSpecialPool)
                {
                    ds_list_add(scr_atr("specialItemsPool"), arg0);
                    
                    if (ds_map_find_value(data, "tags") != "special exc")
                    {
                        scr_characterStatsUpdateAdd("lootedUniques", 1);
                        achivmentCounter(5, "That_Belongs_In_A_Museum");
                    }
                }
                
                return id;
            }
        }
    }
    
    return -4;
}

enum UnknownEnum
{
    Value_6 = 6
}
