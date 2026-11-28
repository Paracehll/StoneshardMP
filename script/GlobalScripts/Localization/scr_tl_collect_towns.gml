function scr_tl_collect_towns()
{
    var rows = [];
    var rowCount = 0;
    var classes = ["City", "Village"];
    
    for (var c = 0; c < 2; c++)
    {
        var places = scr_glmap_getLocationByClass(classes[c]);
        var placeCount = array_length(places);
        
        for (var i = 0; i < placeCount; i++)
        {
            var loc = places[i];
            
            if (!is_struct(loc))
                continue;
            
            var vx = loc.x;
            var vy = loc.y;
            var conditions = "";
            var situations = scr_globaltile_situations_get(vx, vy, true);
            
            if (is_array(situations))
            {
                var situationCount = array_length(situations);
                
                for (var s = 0; s < situationCount; s++)
                    conditions += (((conditions == "") ? "" : ", ") + string(ds_map_find_value_ext(global.rep_situation_titles, situations[s], situations[s])));
            }
            
            var bpf = 0;
            var spf = 0;
            var restockHours = 99999999;
            var econ = scr_globaltile_get("economic_data", vx, vy);
            
            if (is_real(econ) && econ >= 0 && ds_exists(econ, ds_type_map))
            {
                bpf = ds_map_find_value_ext(econ, "BP_Fluctuation", 0);
                spf = ds_map_find_value_ext(econ, "SP_Fluctuation", 0);
                var settlementRestock = scr_globaltile_get("Settlement_Restock", vx, vy, 0);
                
                if (is_real(settlementRestock) && settlementRestock > 0)
                    restockHours = settlementRestock - scr_timeGetPassed(ds_map_find_value_ext(econ, "Settlement_Restock_Timestamp", scr_timeGetTimestamp()), 2);
            }
            
            var row = array_create(11, 0);
            row[0] = scr_tl_town(loc.name);
            row[1] = vx;
            row[2] = vy;
            row[3] = conditions;
            row[4] = bpf;
            row[5] = spf;
            row[6] = scr_globaltile_modifier_get("Trade_Favorability", vx, vy, 0) + (instance_exists(o_player) ? o_player.Trade_Favorability : 0);
            row[7] = scr_globaltile_modifier_get("Stock_Size", vx, vy, 0);
            row[8] = scr_globaltile_modifier_get("Gold_Amount", vx, vy, 0);
            row[9] = restockHours;
            row[10] = scr_tl_town_info(vx, vy);
            rows[rowCount] = row;
            rowCount++;
        }
    }
    
    return rows;
}
