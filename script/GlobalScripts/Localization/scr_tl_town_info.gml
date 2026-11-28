function scr_tl_town_info(arg0, arg1)
{
    var vx = arg0;
    var vy = arg1;
    var lines = "";
    var situations = scr_globaltile_situations_get(vx, vy, true);
    var situationText = "";
    
    if (is_array(situations))
    {
        var situationCount = array_length(situations);
        
        for (var i = 0; i < situationCount; i++)
            situationText += (((situationText == "") ? "" : ", ") + string(ds_map_find_value_ext(global.rep_situation_titles, situations[i], situations[i])));
    }
    
    lines += scr_tl_tf("ti_conditions", (situationText == "") ? scr_tl_t("none") : situationText, "", "");
    var owner = scr_glmap_getOwnerLocation(vx, vy);
    var modifiers = -1;
    
    if (is_struct(owner))
        modifiers = scr_globaltile_get("modifiersMap", owner.x, owner.y, -1, global.globaltile_lookup_temp);
    
    var modText = "";
    
    if (is_real(modifiers) && modifiers >= 0 && ds_exists(modifiers, ds_type_map))
    {
        var key = ds_map_find_first(modifiers);
        
        while (!is_undefined(key))
        {
            var keyName = string(key);
            
            if (string_pos("_BP_Mod", keyName) > 0 || string_pos("_SP_Mod", keyName) > 0 || keyName == "Trade_Favorability" || keyName == "Stock_Size" || keyName == "Gold_Amount" || keyName == "Settlement_Restock")
            {
                var shown = scr_hoversGetAttributeValue(keyName, ds_map_find_value(modifiers, key));
                modText += ("\n  " + string(scr_hoversGetAttributeName(keyName)) + " " + string(scr_hoversGetAttributeString(keyName, shown)));
            }
            
            key = ds_map_find_next(modifiers, key);
        }
    }
    
    lines += ("\n" + ((modText == "") ? scr_tl_t("ti_mods_none") : (scr_tl_t("ti_mods") + modText)));
    var econ = scr_globaltile_get("economic_data", vx, vy);
    
    if (is_real(econ) && econ >= 0 && ds_exists(econ, ds_type_map))
    {
        var bpf = ds_map_find_value_ext(econ, "BP_Fluctuation", 0);
        var spf = ds_map_find_value_ext(econ, "SP_Fluctuation", 0);
        lines += ("\n" + scr_tl_tf("ti_fluct", ((bpf >= 0) ? "+" : "") + string(round(bpf * 100)) + "%", ((spf >= 0) ? "+" : "") + string(round(spf * 100)) + "%", ""));
        var sdd = ds_map_find_value(econ, "supply_demand_data");
        
        if (!is_undefined(sdd) && ds_exists(sdd, ds_type_map))
        {
            var demandText = "";
            var supplyText = "";
            var sdKey = ds_map_find_first(sdd);
            
            while (!is_undefined(sdKey))
            {
                var sdValue = ds_map_find_value(sdd, sdKey);
                
                if (is_real(sdValue) && !is_nan(sdValue) && abs(sdValue) >= 0.005)
                {
                    var sdName = string(sdKey);
                    var pct = ((sdValue >= 0) ? "+" : "") + string(round(sdValue * 100)) + "%";
                    
                    if (string_pos("_Demand", sdName) > 0)
                        demandText += (((demandText == "") ? "" : ", ") + scr_tl_good(string_replace(sdName, "_Demand", "")) + " " + pct);
                    else if (string_pos("_Supply", sdName) > 0)
                        supplyText += (((supplyText == "") ? "" : ", ") + scr_tl_good(string_replace(sdName, "_Supply", "")) + " " + pct);
                }
                
                sdKey = ds_map_find_next(sdd, sdKey);
            }
            
            lines += ("\n" + scr_tl_tf("ti_demand", (demandText == "") ? scr_tl_t("normal") : demandText, "", ""));
            lines += ("\n" + scr_tl_tf("ti_supply", (supplyText == "") ? scr_tl_t("normal") : supplyText, "", ""));
        }
    }
    
    return lines;
}
