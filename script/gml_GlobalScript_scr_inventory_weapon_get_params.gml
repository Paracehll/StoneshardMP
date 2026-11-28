function scr_inventory_weapon_get_params()
{
    idName = ds_map_find_value(data, "idName");
    s_index = scr_item_get_asset(idName, "inv_sprite");
    var _metatype = ds_map_find_value(data, "Metatype");
    type = scr_weapon_array_get_simple("Slot");
    subtype = scr_weapon_array_get_simple("Subtype");
    visorSwitch = scr_weapon_array_get_simple("visorSwitch", idName, "");
    
    if (type == "pick" || type == "tool")
        is_tactical_gear = true;
    
    if (type == "Ring" || type == "Amulet")
        ds_list_add(category, "jewelry");
    else
        ds_list_add(category, string_lower(_metatype));
    
    if (object_index == o_inv_slot)
        ds_list_add(trade_category_list, ds_list_find_value(category, 0));
    
    Tier = scr_weapon_array_get_simple("Tier");
    Material = scr_weapon_array_get_simple("Mat");
    Balance = 0;
    base_price = scr_weapon_array_get_simple("Price");
    scr_inv_weapon_get_hands(type);
    
    if (is_new)
    {
        ds_map_add(data, "Duration", 30 + irandom(70));
        var Duration = scr_weapon_array_get_simple("MaxDuration");
        scr_inv_atr_set("MaxDuration", Duration);
        ds_map_add(data, "Material", Material);
        ds_map_add_list(data, "Main", __dsDebuggerListCreate());
    }
    
    pickup_sound = scr_item_get_asset(idName, "pickup_sound");
    drop_gui_sound = scr_item_get_asset(idName, "drop_gui_sound");
    Balance = scr_weapon_array_get_simple("Balance");
    fireproof = scr_weapon_array_get_simple("fireproof", idName, 0);
    
    if (_metatype == "Weapon")
    {
        slot = "hand";
        fragment_cloth01 = 0;
        fragment_cloth02 = 0;
        fragment_cloth03 = 0;
        fragment_cloth04 = 0;
        fragment_leather01 = 0;
        fragment_leather02 = 0;
        fragment_leather03 = 0;
        fragment_leather04 = 0;
        fragment_metal01 = 0;
        fragment_metal02 = 0;
        fragment_metal03 = 0;
        fragment_metal04 = 0;
        fragment_gold = 0;
        
        if (is_new)
        {
            max_dmg = 0;
            scr_item_attributes_set(true);
        }
        
        DamageType = ds_map_find_value(data, "DamageType");
    }
    else
    {
        if (type == "shield")
            slot = "hand";
        else
            slot = type;
        
        armor_type = scr_weapon_array_get_simple("class");
        Weight = armor_type;
        
        if (slot == "Head")
            isOpen = scr_weapon_array_get_simple("IsOpen");
        
        fragment_cloth01 = scr_weapon_array_get_simple("fragment_cloth01");
        fragment_cloth02 = scr_weapon_array_get_simple("fragment_cloth02");
        fragment_cloth03 = scr_weapon_array_get_simple("fragment_cloth03");
        fragment_cloth04 = scr_weapon_array_get_simple("fragment_cloth04");
        fragment_leather01 = scr_weapon_array_get_simple("fragment_leather01");
        fragment_leather02 = scr_weapon_array_get_simple("fragment_leather02");
        fragment_leather03 = scr_weapon_array_get_simple("fragment_leather03");
        fragment_leather04 = scr_weapon_array_get_simple("fragment_leather04");
        fragment_metal01 = scr_weapon_array_get_simple("fragment_metal01");
        fragment_metal02 = scr_weapon_array_get_simple("fragment_metal02");
        fragment_metal03 = scr_weapon_array_get_simple("fragment_metal03");
        fragment_metal04 = scr_weapon_array_get_simple("fragment_metal04");
        fragment_gold = scr_weapon_array_get_simple("fragment_gold");
        
        if (is_new)
        {
            scr_item_attributes_set(false);
            ds_map_add(data, "Armor_Type", armor_type);
        }
    }
    
    i_index = image_index;
    
    if (is_new)
    {
        scr_weapon_array_get("MaxDuration");
        ds_map_replace(data, "tags", scr_weapon_array_get_simple("tags", idName, "N/A"));
        ds_map_add(data, "rarity", scr_weapon_array_get_simple("rarity"));
    }
}
