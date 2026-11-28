function scr_consum_atr(arg0)
{
    if (!is_string(arg0))
        scr_consum_get_id_name();
    else
        idName = arg0;
    
    __dsDebuggerMapClear(attributes_value_map);
    __dsDebuggerMapClear(attributes_duration_map);
    var _data = ds_map_find_value(global.consum_stat_data, idName);
    
    if (!__is_undefined(_data))
    {
        var _dur = ds_map_find_value(_data, "Duration");
        ds_map_replace(data, "Effects_Duration", _dur);
    }
    else
    {
        if (!object_is_ancestor(object_index, o_loot_arrows_parent))
            show_message_async(object_get_name(object_index));
        
        exit;
    }
    
    scr_consum_get_value_for_hover(idName);
    ds_map_replace(data, "Name", name);
    ds_map_replace(data, "idName", idName);
    Material = ds_map_find_value(_data, "Material");
    ds_map_add(data, "Material", Material);
    sling_ammo = ds_map_find_value(_data, "sling_ammo");
    DestroyOnHit = ds_map_find_value(_data, "destroy_on_hit");
    IsLiquid = ds_map_find_value(_data, "is_liquid");
    IsContainer = ds_map_find_value(_data, "is_container");
    Category = ds_map_find_value(_data, "Cat");
    Diet = ds_map_find_value(_data, "Diet");
    Weight = ds_map_find_value(_data, "Weight");
    ds_map_add(data, "tags", ds_map_find_value(_data, "tags"));
    bMoraleDiet = ds_map_find_value_ext(_data, "MoraleDiet", 0);
    scr_consum_morale_diet_update();
    base_price = ds_map_find_value(_data, "Price");
    price = base_price;
    is_purse = ds_map_find_value(_data, "purse");
    is_bottle_slot = ds_map_find_value(_data, "bottle");
    fodder_value = ds_map_find_value(_data, "fodder");
    fireproof = ds_map_find_value(_data, "fireproof");
    var _cat = ds_map_find_value(_data, "Cat");
    
    if (_cat == "medicine")
        is_medicine = true;
    else if (_cat == "alcohol")
        is_alcohol = true;
    
    var _category = ds_map_find_value(_data, "Cat");
    Category = _category;
    var _sub_category = ds_map_find_value(_data, "Subcat");
    ds_list_add(category, _cat);
    
    if (_sub_category != "" && _sub_category != "quest")
        ds_list_add(category, _sub_category);
    
    if (object_is_ancestor(object_index, o_inv_consum))
    {
        switch (_category)
        {
            case "food":
            case "ingredient":
            case "additive":
                use_text = ds_list_find_value(global.context_menu, 9);
                log_text = scr_actionsLogGetAction("food");
                break;
            
            case "alcohol":
            case "beverage":
            case "potion":
                use_text = ds_list_find_value(global.context_menu, 10);
                log_text = scr_actionsLogGetAction("drink");
                break;
            
            case "tool":
                is_tactical_gear = true;
                use_text = ds_list_find_value(global.context_menu, 11);
                log_text = scr_actionsLogGetAction("tool");
                break;
            
            case "medicine":
            case "other":
            case "scroll":
            case "valuable":
            case "material":
                use_text = ds_list_find_value(global.context_menu, 8);
                log_text = scr_actionsLogGetAction("other");
                break;
            
            case "drug":
                use_text = ds_list_find_value(global.context_menu, 12);
                log_text = scr_actionsLogGetAction("drug");
                break;
            
            case "treatise":
            case "book":
                use_text = ds_list_find_value(global.context_menu, 21);
                log_text = scr_actionsLogGetAction("treatise");
                break;
            
            default:
                use_text = ds_list_find_value(global.context_menu, 8);
                log_text = scr_actionsLogGetAction("other");
        }
        
        if (object_is_ancestor(object_index, o_inv_food_parent))
        {
            use_text = ds_list_find_value(global.context_menu, 9);
            log_text = scr_actionsLogGetAction("food");
        }
        
        if (ds_list_find_index(category, "beverage") >= 0)
        {
            use_text = ds_list_find_value(global.context_menu, 10);
            log_text = scr_actionsLogGetAction("drink");
        }
        
        if (_category == "valuable")
        {
            if (__is_undefined(ds_map_find_value(data, "is_execute")))
            {
                scr_characterStatsUpdateAdd("lootedValuables", 1);
                ds_map_set(data, "is_execute", true);
            }
        }
        
        type = ds_map_find_value_ext(global.consum_type, _category, "");
        var _item_category_list_size = ds_list_size(category);
        
        for (var i = 1; i < _item_category_list_size; i++)
        {
            _cat = ds_list_find_value(category, i);
            var _type = ds_map_find_value_ext(global.consum_type, _cat, "");
            
            if (_type != "")
                type += (", " + _type);
        }
        
        var _trade_category_list = global.tradeCategoryOrder;
        var _trade_category_map = global.tradeCategoryMap;
        var _trade_category_list_size = ds_list_size(_trade_category_list);
        
        for (var i = 1; i < _trade_category_list_size; i++)
        {
            var _trade_category = ds_list_find_value(_trade_category_list, i);
            
            if (ds_list_find_index(trade_category_list, _trade_category) != -1)
                continue;
            
            var _trade_category_array = ds_map_find_value(_trade_category_map, _trade_category);
            
            for (var j = 0; j < _item_category_list_size; j++)
            {
                if (scr_array_contains(_trade_category_array, ds_list_find_value(category, j)))
                    ds_list_add(trade_category_list, _trade_category);
            }
        }
    }
}
