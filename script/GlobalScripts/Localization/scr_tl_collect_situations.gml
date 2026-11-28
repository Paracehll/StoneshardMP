function scr_tl_collect_situations()
{
    var keys = ["fair", "fleaMarket", "bloom", "rut", "competition", "pilgrimage", "occultConsilium", "reinforcements", "gathering", "dangerousRoads", "pest", "nightmares", "delayedSupplies", "disruptedLogistics", "shortage"];
    var keyCount = array_length(keys);
    var towns = [];
    var townCount = 0;
    var classes = ["City", "Village"];
    
    for (var c = 0; c < 2; c++)
    {
        var places = scr_glmap_getLocationByClass(classes[c]);
        var placeCount = array_length(places);
        
        for (var p = 0; p < placeCount; p++)
        {
            if (is_struct(places[p]))
            {
                towns[townCount] = places[p];
                townCount++;
            }
        }
    }
    
    var rows = array_create(keyCount, 0);
    
    for (var i = 0; i < keyCount; i++)
    {
        var key = keys[i];
        var effects = "";
        var mods = scr_settlementSituationGetModifiers(key);
        var modCount = array_length(mods);
        
        for (var m = 0; (m + 1) < modCount; m += 2)
        {
            var modKey = mods[m];
            
            if (modKey == "Grow_Spawn" || modKey == "Spawn_Units")
                continue;
            
            var shown = scr_hoversGetAttributeValue(modKey, mods[m + 1]);
            effects += (((effects == "") ? "" : ", ") + string(scr_hoversGetAttributeName(modKey)) + " " + string(scr_hoversGetAttributeString(modKey, shown)));
        }
        
        var activeIn = "";
        
        for (var t = 0; t < townCount; t++)
        {
            var active = scr_globaltile_situations_get(towns[t].x, towns[t].y, true);
            
            if (is_array(active))
            {
                var activeCount = array_length(active);
                
                for (var a = 0; a < activeCount; a++)
                {
                    if (active[a] == key)
                        activeIn += (((activeIn == "") ? "" : ", ") + scr_tl_town(towns[t].name));
                }
            }
        }
        
        var type = scr_settlementSituationGetType(key);
        var possible = "";
        
        if (type == "positive" || type == "neutral")
        {
            var possibleTowns = ["Osbrook", "Mannshire", "Denbrie", "RottenWillow"];
            
            for (var q = 0; q < 4; q++)
            {
                var allowed = scr_settlementSituationsGet(possibleTowns[q]);
                var allowedCount = array_length(allowed);
                
                for (var w = 0; w < allowedCount; w++)
                {
                    if (allowed[w] == key)
                        possible += (((possible == "") ? "" : ", ") + scr_tl_town(possibleTowns[q]));
                }
            }
        }
        else
        {
            possible = scr_tl_t("any_village");
        }
        
        var row = array_create(7, 0);
        row[0] = string(ds_map_find_value_ext(global.rep_situation_titles, key, key));
        row[1] = string_upper(string_char_at(type, 1)) + string_delete(type, 1, 1);
        row[2] = effects;
        row[3] = activeIn;
        row[4] = possible;
        row[5] = scr_tl_strip(ds_map_find_value_ext(global.rep_situation_descriptions, key, ""));
        row[6] = scr_tl_strip(ds_map_find_value_ext(global.rep_situation_effects, key, ""));
        rows[i] = row;
    }
    
    return rows;
}
