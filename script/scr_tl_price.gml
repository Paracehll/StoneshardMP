function scr_tl_price(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var snap = arg0;
    var commName = arg1;
    var econ = arg2;
    var vx = arg3;
    var vy = arg4;
    var gd = arg5;
    var idn = "comm_" + commName;
    var dat = ds_map_find_value(global.consum_stat_data, idn);
    
    if (is_undefined(dat))
        return -1;
    
    var basePrice = ds_map_find_value(dat, "Price");
    
    if (is_undefined(basePrice) || real(basePrice) == 0)
        return -1;
    
    basePrice = real(basePrice);
    var itemCat = ds_map_find_value(dat, "Cat");
    var itemSub = ds_map_find_value(dat, "Subcat");
    var itemCats = " " + string(itemCat) + " ";
    
    if (!is_undefined(itemSub) && itemSub != "" && itemSub != "quest")
        itemCats += (string(itemSub) + " ");
    
    var itemMat = ds_map_find_value(dat, "Material");
    
    if (is_undefined(itemMat))
        itemMat = "";
    
    var itemTags = ds_map_find_value(dat, "tags");
    
    if (is_undefined(itemTags))
        itemTags = "";
    
    var eligible = false;
    var objs = ds_map_find_value(snap, "objs");
    
    if (is_undefined(objs))
        objs = " ";
    
    if (string_pos(" o_inv_comm_" + commName + " ", objs) > 0)
    {
        eligible = true;
    }
    else
    {
        var buyTags = ds_map_find_value(snap, "Buying_Tags");
        
        if (is_undefined(buyTags))
            buyTags = "";
        
        var tagsOk = true;
        
        if (buyTags != "" && buyTags != "all")
        {
            var tagArray = string_split_custom(string(itemTags), " ");
            var tagCount = array_length(tagArray);
            var wrapped = " " + buyTags + " ";
            
            for (var t = 0; t < tagCount; t++)
            {
                if (string_pos(" " + tagArray[t] + " ", wrapped) == 0)
                    tagsOk = false;
            }
        }
        
        if (tagsOk)
        {
            var cats = ds_map_find_value(snap, "cats");
            
            if (is_undefined(cats))
                cats = " ";
            
            var catArray = string_split_custom(cats, " ");
            var catCount = array_length(catArray);
            
            for (var c = 0; c < catCount; c++)
            {
                var cat = catArray[c];
                
                if (string_pos(" " + cat + " ", itemCats) > 0)
                {
                    if (cat == "food" || cat == "beverage" || cat == "alcohol" || cat == "medicine")
                    {
                        eligible = true;
                    }
                    else
                    {
                        var mats = ds_map_find_value(snap, "mats");
                        
                        if (is_undefined(mats) || mats == " " || mats == "")
                            eligible = true;
                        else
                            eligible = string_pos(" " + itemMat + " ", mats) > 0;
                    }
                    
                    break;
                }
            }
        }
    }
    
    if (!eligible)
        return -1;
    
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
    
    var catBP = 0;
    var catMod = 0;
    var itemCatArray = string_split_custom(itemCats, " ");
    var itemCatCount = array_length(itemCatArray);
    var trade = scr_caravanUpgradeIsOpen("Trade");
    
    for (var i = 0; i < itemCatCount; i++)
    {
        var ic = itemCatArray[i];
        var cap = string_upper(string_char_at(ic, 1)) + string_delete(ic, 1, 1);
        
        if (ic == "mushroom")
            cap = "Herb";
        
        catBP += ds_map_find_value_ext(snap, cap + "_BP", 0);
        
        if (ic == "food" || ic == "valuable" || ic == "alcohol" || ic == "medicine" || ic == "drug" || ic == "ingredient" || ic == "beverage" || ic == "commodity" || ic == "material" || ic == "weapon" || ic == "armor" || ic == "jewelry" || ic == "herb" || ic == "tool")
        {
            catMod += ds_map_find_value_ext(snap, cap + "_BP_Mod", 0);
            
            if (ic == "alcohol" || ic == "medicine" || ic == "food" || ic == "herb" || ic == "commodity" || ic == "valuable" || ic == "ingredient")
                catMod += scr_globaltile_modifier_get(cap + "_BP_Mod", vx, vy);
            
            if (ic == "commodity")
                catMod += (trade * 0.1);
            
            if (sdd != -1 && (ic == "food" || ic == "alcohol" || ic == "medicine" || ic == "weapon" || ic == "armor" || ic == "tool"))
            {
                var dem = ds_map_find_value_ext(sdd, cap + "_Demand", 0);
                
                if (!is_nan(dem))
                    catMod += dem;
            }
        }
    }
    
    var matBP = 0;
    var matMod = 0;
    
    if (itemMat == "gold" || itemMat == "silver" || itemMat == "metal" || itemMat == "leather" || itemMat == "cloth" || itemMat == "wood" || itemMat == "gem")
    {
        var matCap = string_upper(string_char_at(itemMat, 1)) + string_delete(itemMat, 1, 1);
        matBP = ds_map_find_value_ext(snap, matCap + "_BP", 0);
        matMod = ds_map_find_value_ext(snap, matCap + "_BP_Mod", 0);
    }
    
    var commCap = string_upper(string_char_at(commName, 1)) + string_delete(commName, 1, 1);
    var itemBP = ds_map_find_value_ext(snap, commCap + "_BP", 0);
    var itemMod = ds_map_find_value_ext(snap, commCap + "_BP_Mod", 0);
    
    if (sdd != -1)
    {
        var itemDem = ds_map_find_value_ext(sdd, commCap + "_Demand", 0);
        
        if (!is_nan(itemDem))
            itemMod += itemDem;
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
    
    return round(basePrice * (catBP + matBP + itemBP) * (1 + catMod + matMod + itemMod + fluct) * bpMod * (1 + fav));
}
