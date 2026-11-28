function scr_tl_row(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    var snap = arg0;
    var gd = arg1;
    var vx = arg2;
    var vy = arg3;
    var econ = arg4;
    var comms = arg5;
    var commCount = array_length(comms);
    var hasGlobal = is_real(gd) && gd >= 0 && ds_exists(gd, ds_type_map);
    var gold = -1;
    
    if (hasGlobal)
    {
        var tradeList = ds_map_find_value(gd, "trade_list");
        
        if (!is_undefined(tradeList) && ds_exists(tradeList, ds_type_list))
        {
            var tradeSize = ds_list_size(tradeList);
            
            for (var i = 0; i < tradeSize; i++)
            {
                var entry = ds_list_find_value(tradeList, i);
                
                if (ds_exists(entry, ds_type_list) && ds_list_size(entry) > 1 && ds_list_find_value(entry, 0) == "o_inv_moneybag_trade")
                {
                    var entryData = ds_list_find_value(entry, 1);
                    
                    if (ds_exists(entryData, ds_type_map))
                        gold = ds_map_find_value_ext(entryData, "Stack", 0);
                }
            }
        }
    }
    
    var restockHours = 99999999;
    var restockTime = ds_map_find_value_ext(snap, "Restock_Time", 0);
    
    if (hasGlobal && restockTime != 0)
        restockHours = restockTime - scr_timeGetPassed(ds_map_find_value_ext(gd, "restock_timestamp", scr_timeGetTimestamp()), 2);
    
    if (ds_map_find_value_ext(snap, "Global_Restock", 1) && econ != -1)
    {
        var settlementRestock = scr_globaltile_get("Settlement_Restock", vx, vy, 0);
        
        if (is_real(settlementRestock) && settlementRestock > 0)
        {
            var globalHours = settlementRestock - scr_timeGetPassed(ds_map_find_value_ext(econ, "Settlement_Restock_Timestamp", scr_timeGetTimestamp()), 2);
            restockHours = min(restockHours, globalHours);
        }
    }
    
    var goldResets = true;
    
    if (hasGlobal)
    {
        goldResets = ds_map_find_value_ext(gd, "is_restock", false) || ds_map_find_value_ext(gd, "is_restock_gold", false) || restockHours <= 0 || gold < 0;
        var goldRestockTime = ds_map_find_value_ext(snap, "Gold_Restock_Time", 0);
        
        if (goldRestockTime != 0)
        {
            var goldHours = goldRestockTime - scr_timeGetPassed(ds_map_find_value_ext(gd, "gold_restock_timestamp", scr_timeGetTimestamp()), 2);
            
            if (goldHours <= 0)
                goldResets = true;
        }
    }
    
    var goldMod = 1 + (scr_globaltile_modifier_get("Gold_Amount", vx, vy, 0) / 100);
    var goldMin = round(ds_map_find_value_ext(snap, "gold_min", 0) * goldMod);
    var goldMax = round(ds_map_find_value_ext(snap, "gold_max", 0) * goldMod);
    var prices = array_create(commCount, -1);
    var buysAny = false;
    var priceGd = gd;
    
    if (!hasGlobal)
        priceGd = snap;
    
    for (var p = 0; p < commCount; p++)
    {
        prices[p] = scr_tl_price(snap, comms[p], econ, vx, vy, priceGd);
        
        if (prices[p] >= 0)
            buysAny = true;
    }
    
    var cats = arg8;
    var catCount = array_length(cats);
    var factors = array_create(catCount, -1);
    var buysAnyCat = false;
    
    for (var q = 0; q < catCount; q++)
    {
        factors[q] = scr_tl_catfactor(snap, cats[q], econ, vx, vy, priceGd);
        
        if (factors[q] >= 0)
            buysAnyCat = true;
    }
    
    var mats = ds_map_find_value_ext(snap, "mats", " ");
    var buyTags = ds_map_find_value_ext(snap, "Buying_Tags", "");
    var restricted = string_replace_all(mats, " ", "") != "" || buyTags != "";
    var allowed = "";
    var matArray = string_split_custom(mats, " ");
    var matCount = array_length(matArray);
    
    for (var m = 0; m < matCount; m++)
    {
        var matName = matArray[m];
        
        if (matName == "" || matName == "all")
            continue;
        
        matName = scr_tl_mat(matName);
        
        if (string_pos(matName, allowed) > 0)
            continue;
        
        allowed += (((allowed == "") ? "" : ", ") + matName);
    }
    
    var tagArray = string_split_custom(string(buyTags), " ");
    var tagCount = array_length(tagArray);
    
    for (var tg = 0; tg < tagCount; tg++)
    {
        if (tagArray[tg] != "")
            allowed += (((allowed == "") ? "" : ", ") + scr_tl_mat(tagArray[tg]));
    }
    
    var sellText = array_create(commCount, "");
    var sellPrice = array_create(commCount, -1);
    var sellOdds = array_create(commCount, -1);
    var sellsAny = false;
    var sellSpec = ds_map_find_value_ext(snap, "sell", "");
    
    if (is_string(sellSpec) && sellSpec != "")
    {
        var sellList = -1;
        
        if (hasGlobal)
        {
            sellList = ds_map_find_value(gd, "trade_list");
            
            if (is_undefined(sellList) || !ds_exists(sellList, ds_type_list))
                sellList = -1;
        }
        
        var stockKnown = sellList != -1 && !ds_map_find_value_ext(gd, "is_restock", false) && restockHours > 0;
        var stockLoc = scr_globaltile_modifier_get("Stock_Size", vx, vy) + (0.1 * scr_caravanUpgradeIsOpen("Trade"));
        
        if (hasGlobal)
            stockLoc += ds_map_find_value_ext(gd, "bonus_stock_size", 0);
        
        var stockMin = ds_map_find_value_ext(snap, "stock_min", 1) + stockLoc;
        var stockMax = ds_map_find_value_ext(snap, "stock_max", 1) + stockLoc;
        var specParts = string_split_custom(sellSpec, " ");
        var specCount = array_length(specParts);
        
        for (var sp = 0; sp < specCount; sp++)
        {
            var fields = string_split_custom(specParts[sp], ":");
            
            if (array_length(fields) < 4)
                continue;
            
            var commIdx = -1;
            
            for (var ci = 0; ci < commCount; ci++)
            {
                if (comms[ci] == fields[0])
                    commIdx = ci;
            }
            
            if (commIdx < 0)
                continue;
            
            var qtyText = "";
            
            if (stockKnown)
            {
                var have = 0;
                var listSize = ds_list_size(sellList);
                
                for (var li = 0; li < listSize; li++)
                {
                    var stockEntry = ds_list_find_value(sellList, li);
                    
                    if (ds_exists(stockEntry, ds_type_list) && ds_list_find_value(stockEntry, 0) == ("o_inv_comm_" + fields[0]))
                    {
                        var entryStack = (ds_list_size(stockEntry) > 6) ? ds_list_find_value(stockEntry, 6) : 1;
                        have += ((is_real(entryStack) && entryStack > 0) ? entryStack : 1);
                    }
                }
                
                qtyText = string(have);
            }
            else
            {
                var qtyLo = max(0, round(stockMin * real(fields[1])));
                var qtyHi = max(0, round(stockMax * real(fields[2])));
                
                if (qtyHi <= 0)
                    continue;
                
                qtyText = (qtyLo == qtyHi) ? string(qtyHi) : (string(qtyLo) + "-" + string(qtyHi));
                
                if (real(fields[3]) > 1)
                    qtyText += "?";
            }
            
            sellText[commIdx] = qtyText;
            sellOdds[commIdx] = [real(fields[1]), real(fields[2]), real(fields[3]), stockMin, stockMax, stockKnown, stockKnown ? real(qtyText) : -1];
            sellPrice[commIdx] = scr_tl_sellprice(snap, fields[0], econ, vx, vy, priceGd);
            sellsAny = true;
        }
    }
    
    var row = array_create(24, 0);
    row[0] = arg7;
    row[1] = ds_map_find_value_ext(snap, "occupation", "");
    row[2] = arg6;
    row[3] = gold;
    row[4] = goldMin;
    row[5] = goldMax;
    row[6] = goldResets;
    row[7] = restockHours;
    row[8] = prices;
    row[9] = buysAny;
    row[10] = factors;
    row[11] = buysAnyCat;
    row[12] = restricted;
    row[13] = allowed;
    row[14] = sellText;
    row[15] = sellPrice;
    row[16] = sellsAny;
    row[17] = sellOdds;
    row[18] = vx;
    row[19] = vy;
    row[20] = goldMod;
    row[21] = ds_map_find_value_ext(snap, "gold_min", 0);
    row[22] = ds_map_find_value_ext(snap, "gold_max", 0);
    row[23] = scr_tl_buymodel(snap, priceGd, econ, vx, vy);
    return row;
}
