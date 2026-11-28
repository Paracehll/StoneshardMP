function scr_bs_skill_info(arg0, arg1)
{
    var key = string(arg0);
    var formKey = string(arg1);
    
    if (!scr_bs_is_map(bs_skill_cache))
        bs_skill_cache = ds_map_create();
    
    var cacheKey = formKey + ">" + key;
    var cached = ds_map_find_value(bs_skill_cache, cacheKey);
    
    if (is_array(cached))
        return cached;
    
    if (!scr_bs_is_map(bs_skrow))
    {
        bs_skrow = ds_map_create();
        bs_sk_kd = -1;
        bs_sk_range = -1;
        
        if (variable_global_exists("skills_stat_csv") && is_array(global.skills_stat_csv))
        {
            var tbl = global.skills_stat_csv;
            var rowCount = array_length(tbl);
            var head = scr_bs_at(tbl, 0, []);
            var headCount = is_array(head) ? array_length(head) : 0;
            
            for (var c = 0; c < headCount; c++)
            {
                var headName = string_trim(string(head[c]));
                
                if (headName == "KD")
                    bs_sk_kd = c;
                else if (headName == "Range")
                    bs_sk_range = c;
            }
            
            for (var r = 1; r < rowCount; r++)
            {
                var row = tbl[r];
                
                if (!is_array(row) || array_length(row) == 0)
                    continue;
                
                var rowKey = string_trim(string(row[0]));
                
                if (rowKey != "" && !ds_map_exists(bs_skrow, rowKey))
                    ds_map_add(bs_skrow, rowKey, r);
            }
        }
    }
    
    var statRow = ds_map_find_value(bs_skrow, key);
    var active = is_numeric(statRow);
    var objName = "";
    
    if (active)
    {
        objName = "o_skill_" + string_lower(key) + "_ico";
    }
    else
    {
        if (!scr_bs_is_map(bs_skicons))
            bs_skicons = scr_bs_pair_map(scr_bs_skill_icon_data());
        
        var passObj = ds_map_find_value(bs_skicons, key);
        
        if (is_string(passObj))
            objName = passObj;
    }
    
    var spr = -1;
    
    if (objName != "")
    {
        var obj = asset_get_index(objName);
        
        if (object_exists(obj) && object_get_name(obj) == objName)
        {
            var objSpr = object_get_sprite(obj);
            
            if (sprite_exists(objSpr))
                spr = objSpr;
        }
    }
    
    var kindLine = "";
    
    if (active)
    {
        kindLine = scr_bs_t("kind_active");
        var kindSep = scr_bs_t("list_sep");
        var statLine = scr_bs_at(global.skills_stat_csv, statRow, []);
        
        if (bs_sk_range >= 0)
        {
            var rangeText = string_trim(string(scr_bs_at(statLine, bs_sk_range, "")));
            
            if (rangeText == "vis")
                kindLine += (kindSep + scr_bs_t("range_vision"));
            else if (rangeText == "range")
                kindLine += (kindSep + scr_bs_t("range_weapon"));
            else if (rangeText != "" && string_digits(rangeText) == rangeText && real(rangeText) > 0)
                kindLine += (kindSep + scr_bs_tf("range_n", rangeText));
        }
        
        if (bs_sk_kd >= 0)
        {
            var kdText = string_trim(string(scr_bs_at(statLine, bs_sk_kd, "")));
            
            if (kdText != "" && string_digits(kdText) == kdText && real(kdText) > 0)
                kindLine += (kindSep + scr_bs_tf("cooldown_n", kdText));
        }
    }
    else if (objName != "")
    {
        kindLine = scr_bs_t("kind_passive");
    }
    
    var desc = "";
    
    if (variable_global_exists("skill_desc") && scr_bs_is_map(global.skill_desc))
    {
        var found = ds_map_find_value(global.skill_desc, key);
        
        if (is_string(found) && found != key)
            desc = found;
    }
    
    var vals = "";
    
    if (formKey != "" && string_pos("/*", desc) > 0)
    {
        if (!scr_bs_is_map(bs_skvals))
            bs_skvals = scr_bs_pair_map(scr_bs_skill_values());
        
        var found2 = ds_map_find_value(bs_skvals, formKey + ">" + key);
        
        if (is_string(found2) && found2 != "")
            vals = ";" + found2 + ";";
    }
    
    var openTag = "/*";
    var closeTag = "*/";
    var leftX = 0;
    var filled = 0;
    var guard = 0;
    var openPos = string_pos(openTag, desc);
    
    while (openPos > 0 && guard < 100)
    {
        guard++;
        var rest = string_delete(desc, 1, openPos + 1);
        var closePos = string_pos(closeTag, rest);
        
        if (closePos > 0)
        {
            var phKey = string_copy(rest, 1, closePos - 1);
            var shown = "X";
            
            if (vals != "" && phKey != "")
            {
                var valPos = string_pos(";" + phKey + "=", vals);
                
                if (valPos > 0)
                {
                    var valRest = string_delete(vals, 1, valPos + string_length(phKey) + 1);
                    var valEnd = string_pos(";", valRest);
                    
                    if (valEnd > 1)
                        shown = string_copy(valRest, 1, valEnd - 1);
                }
            }
            
            if (shown == "X")
                leftX++;
            else
                filled++;
            
            desc = string_copy(desc, 1, openPos - 1) + shown + string_delete(rest, 1, closePos + 1);
        }
        else
        {
            desc = string_copy(desc, 1, openPos - 1) + rest;
        }
        
        openPos = string_pos(openTag, desc);
    }
    
    desc = string_trim(desc);
    var info = [spr, scr_bs_skill_name(key), desc, kindLine, leftX, filled];
    ds_map_set(bs_skill_cache, cacheKey, info);
    return info;
}
