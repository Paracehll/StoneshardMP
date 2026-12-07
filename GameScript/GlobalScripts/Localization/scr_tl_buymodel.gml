function scr_tl_buymodel(arg0, arg1, arg2, arg3, arg4)
{
    var snap = arg0;
    var gd = arg1;
    var econ = arg2;
    var vx = arg3;
    var vy = arg4;
    var sdd = -1;
    var fluct = 0;
    
    if (is_real(econ) && econ >= 0 && ds_exists(econ, ds_type_map))
    {
        sdd = ds_map_find_value(econ, "supply_demand_data");
        
        if (is_undefined(sdd) || !ds_exists(sdd, ds_type_map))
            sdd = -1;
        
        if (ds_map_find_value_ext(snap, "Price_Fluctuations", 1))
            fluct = ds_map_find_value_ext(econ, "BP_Fluctuation", 0);
    }
    
    var catNames = ["food", "valuable", "alcohol", "treatise", "medicine", "drug", "scroll", "junk", "ingredient", "beverage", "commodity", "treasure", "book", "material", "weapon", "armor", "jewelry", "tool", "bag", "backpack", "additive", "ammo", "herb", "mushroom", "schematic", "recipe"];
    var catCount = array_length(catNames);
    var catBP = array_create(catCount, 0);
    var catMod = array_create(catCount, 0);
    var trade = scr_caravanUpgradeIsOpen("Trade");
    
    for (var i = 0; i < catCount; i++)
    {
        var cn = catNames[i];
        var cap = string_upper(string_char_at(cn, 1)) + string_delete(cn, 1, 1);
        
        if (cn == "mushroom")
            cap = "Herb";
        
        catBP[i] = ds_map_find_value_ext(snap, cap + "_BP", 0);
        
        if (cn == "food" || cn == "valuable" || cn == "alcohol" || cn == "medicine" || cn == "drug" || cn == "ingredient" || cn == "beverage" || cn == "commodity" || cn == "material" || cn == "weapon" || cn == "armor" || cn == "jewelry" || cn == "herb" || cn == "tool")
        {
            var m = ds_map_find_value_ext(snap, cap + "_BP_Mod", 0);
            
            if (cn == "alcohol" || cn == "medicine" || cn == "food" || cn == "herb" || cn == "commodity" || cn == "valuable" || cn == "ingredient")
                m += scr_globaltile_modifier_get(cap + "_BP_Mod", vx, vy);
            
            if (cn == "commodity")
                m += (trade * 0.1);
            
            if (sdd != -1 && (cn == "food" || cn == "alcohol" || cn == "medicine" || cn == "weapon" || cn == "armor" || cn == "tool"))
            {
                var dem = ds_map_find_value_ext(sdd, cap + "_Demand", 0);
                
                if (!is_nan(dem))
                    m += dem;
            }
            
            catMod[i] = m;
        }
    }
    
    var matNames = ["gold", "silver", "metal", "leather", "cloth", "wood", "gem"];
    var matCount = array_length(matNames);
    var matBP = array_create(matCount, 0);
    var matMod = array_create(matCount, 0);
    
    for (var j = 0; j < matCount; j++)
    {
        var matCap = string_upper(string_char_at(matNames[j], 1)) + string_delete(matNames[j], 1, 1);
        matBP[j] = ds_map_find_value_ext(snap, matCap + "_BP", 0);
        matMod[j] = ds_map_find_value_ext(snap, matCap + "_BP_Mod", 0);
    }
    
    var bpMod = ds_map_find_value_ext(snap, "Buying_Prices", 1) + ds_map_find_value_ext(gd, "bonus_buying_price", 0);
    var fav = ds_map_find_value_ext(snap, "Trade_Favorability_Base", 0) + scr_globaltile_modifier_get("Trade_Favorability", vx, vy);
    
    if (instance_exists(o_player))
        fav += o_player.Trade_Favorability;
    
    if (ds_map_find_value_ext(snap, "is_follower", 0) && variable_global_exists("caravanFollowersList") && is_real(global.caravanFollowersList) && global.caravanFollowersList >= 0 && ds_exists(global.caravanFollowersList, ds_type_list))
    {
        var loyalty = scr_caravanFollowerLoyaltyGet(ds_map_find_value_ext(snap, "object", "all"));
        
        if (loyalty >= 50)
            fav += 0.05;
        
        if (loyalty >= 75)
            fav += 0.05;
        
        if (loyalty >= 100)
            fav += 0.1;
    }
    
    var model = array_create(20, 0);
    model[0] = ds_map_find_value_ext(snap, "cats", " ");
    model[1] = ds_map_find_value_ext(snap, "mats", " ");
    model[2] = ds_map_find_value_ext(snap, "Buying_Tags", "");
    model[3] = ds_map_find_value_ext(snap, "objs", " ");
    model[4] = catNames;
    model[5] = catBP;
    model[6] = catMod;
    model[7] = matBP;
    model[8] = matMod;
    model[9] = fluct;
    model[10] = bpMod * (1 + fav);
    model[11] = ds_map_find_value_ext(snap, "Curse_BP", 0.15);
    model[12] = ds_map_find_value_ext(snap, "is_buys_curse_item", false);
    model[13] = ds_map_find_value_ext(snap, "Stolen_Goods", false);
    model[14] = ds_map_find_value_ext(snap, "Durability_Threshold", 50);
    model[15] = ds_map_find_value_ext(snap, "Buying_Tier", 0);
    model[16] = ds_map_find_value_ext(snap, "Buying_Quality", "");
    model[17] = ds_map_find_value_ext(snap, "town", "");
    model[18] = ds_map_find_value_ext(snap, "location_town", "");
    model[19] = string_split_custom(string(model[0]), " ");
    return model;
}
