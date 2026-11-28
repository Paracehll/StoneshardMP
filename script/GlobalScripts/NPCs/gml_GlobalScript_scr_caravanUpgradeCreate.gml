function scr_caravanUpgradeCreate(arg0, arg1, arg2, arg3, arg4, arg5 = 0)
{
    var _upgrade = scr_guiCreateInteractive(arg0, 357, arg0.depth - 2, arg3, arg4);
    
    with (_upgrade)
    {
        var _spriteIndex = __asset_get_index("s_caravanUpgrade_" + arg1);
        sprite_index = (_spriteIndex == -1) ? s_empty : _spriteIndex;
        key = arg1;
        itemsArray = arg2;
        itemsArrayLength = array_length(itemsArray);
        requiredUpgradesCount = arg5;
        
        if (ds_list_find_index(global.caravanUpgradesBasicList, arg1) == -1)
        {
            type = ds_map_find_value_ext(global.caravan_upgrade_type, "upgrade", "N/A");
            typeColor = make_colour_rgb(114, 222, 142);
        }
        else
        {
            type = ds_map_find_value_ext(global.caravan_upgrade_type, "basic", "N/A");
            typeColor = make_colour_rgb(157, 154, 154);
        }
        
        title = ds_map_find_value_ext(global.caravan_upgrade_names, key, "N/A");
        effects = ds_map_find_value_ext(global.caravan_upgrade_effects, key, "N/A");
        description = ds_map_find_value_ext(global.caravan_upgrade_descriptions, key, "N/A");
        is_open = scr_caravanUpgradeIsOpen(key);
        event_user(1);
    }
    
    return _upgrade;
}
