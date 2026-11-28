function scr_tl_catfactor(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var snap = arg0;
    var cat = arg1;
    var econ = arg2;
    var vx = arg3;
    var vy = arg4;
    var gd = arg5;
    var cats = ds_map_find_value(snap, "cats");
    
    if (is_undefined(cats) || string_pos(" " + cat + " ", cats) == 0)
        return -1;
    
    var cap = string_upper(string_char_at(cat, 1)) + string_delete(cat, 1, 1);
    var catBP = ds_map_find_value_ext(snap, cap + "_BP", 0);
    var catMod = 0;
    
    if (cat == "food" || cat == "valuable" || cat == "alcohol" || cat == "medicine" || cat == "drug" || cat == "ingredient" || cat == "beverage" || cat == "commodity" || cat == "material" || cat == "weapon" || cat == "armor" || cat == "jewelry" || cat == "herb" || cat == "tool")
        catMod += ds_map_find_value_ext(snap, cap + "_BP_Mod", 0);
    
    if (cat == "alcohol" || cat == "medicine" || cat == "food" || cat == "herb" || cat == "commodity" || cat == "valuable" || cat == "ingredient")
        catMod += scr_globaltile_modifier_get(cap + "_BP_Mod", vx, vy);
    
    var fluct = 0;
    
    if (is_real(econ) && econ >= 0 && ds_exists(econ, ds_type_map))
    {
        if (ds_map_find_value_ext(snap, "Price_Fluctuations", 1))
            fluct = ds_map_find_value_ext(econ, "BP_Fluctuation", 0);
        
        if (cat == "food" || cat == "alcohol" || cat == "medicine" || cat == "weapon" || cat == "armor" || cat == "tool")
        {
            var sdd = ds_map_find_value(econ, "supply_demand_data");
            
            if (!is_undefined(sdd) && ds_exists(sdd, ds_type_map))
            {
                var dem = ds_map_find_value_ext(sdd, cap + "_Demand", 0);
                
                if (!is_nan(dem))
                    catMod += dem;
            }
        }
    }
    
    var bpMod = ds_map_find_value_ext(snap, "Buying_Prices", 1) + ds_map_find_value_ext(gd, "bonus_buying_price", 0);
    var fav = ds_map_find_value_ext(snap, "Trade_Favorability_Base", 0) + scr_globaltile_modifier_get("Trade_Favorability", vx, vy);
    
    if (instance_exists(o_player))
        fav += o_player.Trade_Favorability;
    
    return catBP * (1 + catMod + fluct) * bpMod * (1 + fav);
}
