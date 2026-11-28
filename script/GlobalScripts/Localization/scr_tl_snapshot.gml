function scr_tl_snapshot(arg0)
{
    var inst = arg0;
    
    if (!instance_exists(inst))
        return false;
    
    if (!variable_instance_exists(inst, "id_name") || !variable_instance_exists(inst, "village_xy"))
        return false;
    
    var idn = variable_instance_get(inst, "id_name");
    
    if (!is_string(idn) || idn == "")
        return false;
    
    if (variable_instance_exists(inst, "is_simple") && variable_instance_get(inst, "is_simple"))
        return false;
    
    var vxy = variable_instance_get(inst, "village_xy");
    
    if (!is_array(vxy) || array_length(vxy) < 2)
        return false;
    
    var vx = vxy[0];
    var vy = vxy[1];
    
    if (vx == 0 && vy == 0)
    {
        if (!variable_global_exists("osbrook_x") || !variable_global_exists("osbrook_y"))
            return false;
        
        vx = global.osbrook_x;
        vy = global.osbrook_y;
    }
    
    var npcData = scr_globaltile_get("npc_data", vx, vy);
    
    if (is_undefined(npcData) || !is_real(npcData) || npcData < 0 || !ds_exists(npcData, ds_type_map))
        return false;
    
    var gd = ds_map_find_value(npcData, idn);
    
    if (is_undefined(gd) || !is_real(gd) || !ds_exists(gd, ds_type_map))
        return false;
    
    if (!ds_map_exists(gd, "trade_list"))
        return false;
    
    var canTrade = false;
    
    if (variable_instance_exists(inst, "can_trade_array"))
    {
        var tradeHours = variable_instance_get(inst, "can_trade_array");
        
        if (is_array(tradeHours))
        {
            var periodCount = array_length(tradeHours);
            
            for (var tp = 0; tp < periodCount; tp++)
            {
                if (tradeHours[tp])
                    canTrade = true;
            }
        }
    }
    
    if (!canTrade)
    {
        if (ds_map_exists(gd, "tl_snapshot"))
            ds_map_delete(gd, "tl_snapshot");
        
        return true;
    }
    
    var snap = ds_map_create();
    ds_map_add(snap, "name", string(variable_instance_get(inst, "name")));
    ds_map_add(snap, "occupation", variable_instance_exists(inst, "occupation") ? string(variable_instance_get(inst, "occupation")) : "");
    ds_map_add(snap, "town", variable_instance_exists(inst, "town") ? string(variable_instance_get(inst, "town")) : "");
    ds_map_add(snap, "object", object_get_name(inst.object_index));
    ds_map_add(snap, "vx", vx);
    ds_map_add(snap, "vy", vy);
    ds_map_add(snap, "ts", scr_timeGetTimestamp());
    var keys = ["Restock_Time", "Gold_Restock_Time", "Global_Restock", "Price_Fluctuations", "Buying_Prices", "Trade_Favorability_Base", "is_follower", "Buying_Tags", "Food_BP", "Beverage_BP", "Alcohol_BP", "Medicine_BP", "Jewelry_BP", "Valuable_BP", "Drug_BP", "Scroll_BP", "Junk_BP", "Ingredient_BP", "Commodity_BP", "Treasure_BP", "Treatise_BP", "Weapon_BP", "Armor_BP", "Book_BP", "Material_BP", "Tool_BP", "Bag_BP", "Backpack_BP", "Additive_BP", "Ammo_BP", "Herb_BP", "Recipe_BP", "Schematic_BP", "Food_BP_Mod", "Beverage_BP_Mod", "Alcohol_BP_Mod", "Medicine_BP_Mod", "Weapon_BP_Mod", "Armor_BP_Mod", "Jewelry_BP_Mod", "Valuable_BP_Mod", "Drug_BP_Mod", "Ingredient_BP_Mod", "Commodity_BP_Mod", "Material_BP_Mod", "Herb_BP_Mod", "Tool_BP_Mod", "Gold_BP", "Silver_BP", "Metal_BP", "Leather_BP", "Cloth_BP", "Wood_BP", "Gem_BP", "Gold_BP_Mod", "Silver_BP_Mod", "Metal_BP_Mod", "Leather_BP_Mod", "Cloth_BP_Mod", "Wood_BP_Mod", "Gem_BP_Mod", "Wheat_BP", "Coal_BP", "Salt_BP", "Timber_BP", "Ale_BP", "Wine_BP", "Cider_BP", "Wheat_BP_Mod", "Coal_BP_Mod", "Salt_BP_Mod", "Timber_BP_Mod", "Ale_BP_Mod", "Wine_BP_Mod", "Cider_BP_Mod", "Selling_Prices", "Restock_Type", "Food_SP_Mod", "Beverage_SP_Mod", "Alcohol_SP_Mod", "Medicine_SP_Mod", "Weapon_SP_Mod", "Armor_SP_Mod", "Jewelry_SP_Mod", "Valuable_SP_Mod", "Drug_SP_Mod", "Ingredient_SP_Mod", "Treatise_SP_Mod", "Commodity_SP_Mod", "Material_SP_Mod", "Tool_SP_Mod", "Ammo_SP_Mod", "Gold_SP_Mod", "Silver_SP_Mod", "Metal_SP_Mod", "Leather_SP_Mod", "Cloth_SP_Mod", "Wood_SP_Mod", "Gem_SP_Mod", "Wheat_SP_Mod", "Coal_SP_Mod", "Salt_SP_Mod", "Timber_SP_Mod", "Ale_SP_Mod", "Wine_SP_Mod", "Cider_SP_Mod", "Curse_BP", "is_buys_curse_item", "Stolen_Goods", "Durability_Threshold", "Buying_Tier", "Buying_Quality", "location_town"];
    var keyCount = array_length(keys);
    
    for (var i = 0; i < keyCount; i++)
    {
        var k = keys[i];
        
        if (variable_instance_exists(inst, k))
            ds_map_add(snap, k, variable_instance_get(inst, k));
    }
    
    var baseKeys = ["Alcohol_BP_Mod", "Medicine_BP_Mod", "Food_BP_Mod", "Herb_BP_Mod", "Commodity_BP_Mod", "Valuable_BP_Mod", "Ingredient_BP_Mod", "Alcohol_SP_Mod", "Medicine_SP_Mod", "Food_SP_Mod", "Commodity_SP_Mod"];
    var baseCount = array_length(baseKeys);
    
    for (var j = 0; j < baseCount; j++)
    {
        var bk = baseKeys[j] + "_Base";
        
        if (variable_instance_exists(inst, bk))
            ds_map_replace(snap, baseKeys[j], variable_instance_get(inst, bk));
    }
    
    var gold0 = 0;
    var gold1 = 0;
    
    if (variable_instance_exists(inst, "Gold_Amount_Base"))
    {
        var gab = variable_instance_get(inst, "Gold_Amount_Base");
        
        if (is_array(gab) && array_length(gab) >= 2)
        {
            gold0 = gab[0];
            gold1 = gab[1];
        }
    }
    
    var stock0 = 1;
    var stock1 = 1;
    
    if (variable_instance_exists(inst, "Stock_Size_Base"))
    {
        var ssb = variable_instance_get(inst, "Stock_Size_Base");
        
        if (is_array(ssb) && array_length(ssb) >= 2)
        {
            stock0 = ssb[0];
            stock1 = ssb[1];
        }
    }
    
    ds_map_add(snap, "stock_min", stock0);
    ds_map_add(snap, "stock_max", stock1);
    ds_map_add(snap, "gold_min", gold0);
    ds_map_add(snap, "gold_max", gold1);
    var cats = "";
    
    if (variable_instance_exists(inst, "buying_loot_category"))
    {
        var catList = variable_instance_get(inst, "buying_loot_category");
        
        if (is_real(catList) && catList >= 0 && ds_exists(catList, ds_type_list))
        {
            var catSize = ds_list_size(catList);
            
            for (var c = 0; c < catSize; c += 2)
                cats += (" " + string(ds_list_find_value(catList, c)));
        }
    }
    
    ds_map_add(snap, "cats", cats + " ");
    var mats = "";
    
    if (variable_instance_exists(inst, "buying_material_list"))
    {
        var matList = variable_instance_get(inst, "buying_material_list");
        
        if (is_real(matList) && matList >= 0 && ds_exists(matList, ds_type_list))
        {
            var matSize = ds_list_size(matList);
            
            for (var m = 0; m < matSize; m++)
                mats += (" " + string(ds_list_find_value(matList, m)));
        }
    }
    
    ds_map_add(snap, "mats", mats + " ");
    var objs = "";
    
    if (variable_instance_exists(inst, "buying_loot_object"))
    {
        var objList = variable_instance_get(inst, "buying_loot_object");
        
        if (is_real(objList) && objList >= 0 && ds_exists(objList, ds_type_list))
        {
            var objSize = ds_list_size(objList);
            
            for (var o = 0; o < objSize; o += 2)
            {
                var objIndex = ds_list_find_value(objList, o);
                
                if (is_real(objIndex) && object_exists(objIndex))
                    objs += (" " + object_get_name(objIndex));
            }
        }
    }
    
    ds_map_add(snap, "objs", objs + " ");
    ds_map_replace(gd, "tl_snapshot", json_encode(snap));
    ds_map_destroy(snap);
    return true;
}
