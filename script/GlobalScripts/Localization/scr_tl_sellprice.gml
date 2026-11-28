function scr_tl_sellprice(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var snap = arg0;
    var commName = arg1;
    var econ = arg2;
    var vx = arg3;
    var vy = arg4;
    var gd = arg5;
    var dat = ds_map_find_value(global.consum_stat_data, "comm_" + commName);
    
    if (is_undefined(dat))
        return -1;
    
    var basePrice = ds_map_find_value(dat, "Price");
    
    if (is_undefined(basePrice) || real(basePrice) == 0)
        return -1;
    
    basePrice = real(basePrice);
    var itemCats = " " + string(ds_map_find_value(dat, "Cat")) + " ";
    var itemSub = ds_map_find_value(dat, "Subcat");
    
    if (!is_undefined(itemSub) && itemSub != "" && itemSub != "quest")
        itemCats += (string(itemSub) + " ");
    
    var itemMat = ds_map_find_value(dat, "Material");
    
    if (is_undefined(itemMat))
        itemMat = "";
    
    var sdd = -1;
    var fluct = 0;
    
    if (is_real(econ) && econ >= 0 && ds_exists(econ, ds_type_map))
    {
        sdd = ds_map_find_value(econ, "supply_demand_data");
        
        if (is_undefined(sdd) || !ds_exists(sdd, ds_type_map))
            sdd = -1;
        
        if (ds_map_find_value_ext(snap, "Price_Fluctuations", 1))
            fluct = ds_map_find_value_ext(econ, "SP_Fluctuation", 0);
    }
    
    var catMod = 0;
    var catArray = string_split_custom(itemCats, " ");
    var catCount = array_length(catArray);
    
    for (var i = 0; i < catCount; i++)
    {
        var ic = catArray[i];
        var cap = string_upper(string_char_at(ic, 1)) + string_delete(ic, 1, 1);
        var modKey = "";
        
        if (ic == "food" || ic == "valuable" || ic == "alcohol" || ic == "medicine" || ic == "drug" || ic == "beverage" || ic == "commodity" || ic == "material" || ic == "weapon" || ic == "armor" || ic == "jewelry" || ic == "tool" || ic == "ammo")
            modKey = cap + "_SP_Mod";
        else if (ic == "ingredient")
            modKey = "Treatise_SP_Mod";
        
        if (modKey == "")
            continue;
        
        catMod += ds_map_find_value_ext(snap, modKey, 0);
        
        if (ic == "alcohol" || ic == "medicine" || ic == "food" || ic == "commodity")
            catMod += scr_globaltile_modifier_get(cap + "_SP_Mod", vx, vy);
        
        if (sdd != -1 && (ic == "food" || ic == "alcohol" || ic == "medicine" || ic == "weapon" || ic == "armor" || ic == "tool"))
        {
            var sup = ds_map_find_value_ext(sdd, cap + "_Supply", 0);
            
            if (!is_nan(sup))
                catMod += sup;
        }
    }
    
    var matMod = 0;
    
    if (itemMat == "gold" || itemMat == "silver" || itemMat == "metal" || itemMat == "leather" || itemMat == "cloth" || itemMat == "wood" || itemMat == "gem")
        matMod = ds_map_find_value_ext(snap, string_upper(string_char_at(itemMat, 1)) + string_delete(itemMat, 1, 1) + "_SP_Mod", 0);
    
    var commCap = string_upper(string_char_at(commName, 1)) + string_delete(commName, 1, 1);
    var itemMod = ds_map_find_value_ext(snap, commCap + "_SP_Mod", 0);
    
    if (sdd != -1)
    {
        var itemSup = ds_map_find_value_ext(sdd, commCap + "_Supply", 0);
        
        if (!is_nan(itemSup))
            itemMod += itemSup;
    }
    
    var spMod = ds_map_find_value_ext(snap, "Selling_Prices", 1) + ds_map_find_value_ext(gd, "bonus_selling_price", 0);
    var fav = ds_map_find_value_ext(snap, "Trade_Favorability_Base", 0) + scr_globaltile_modifier_get("Trade_Favorability", vx, vy);
    
    if (instance_exists(o_player))
        fav += o_player.Trade_Favorability;
    
    return round(basePrice * (1 + catMod + matMod + itemMod + fluct) * spMod * (1 - fav));
}
