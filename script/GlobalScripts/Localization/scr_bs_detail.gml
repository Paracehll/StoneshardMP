function scr_bs_detail(arg0, arg1, arg2, arg3, arg4)
{
    var ent = scr_bs_at(bs_entries, arg0, -1);
    
    if (!is_array(ent) || !scr_bs_is_map(bs_cols))
        return [];
    
    var keys = scr_bs_at(ent, 4, []);
    var rows = scr_bs_at(ent, 5, []);
    var objs = scr_bs_at(ent, 8, []);
    var form = clamp(arg1, 0, max(0, array_length(keys) - 1));
    var key = scr_bs_at(keys, form, "");
    var row = scr_bs_at(rows, form, -1);
    var objName = scr_bs_at(objs, form, "");
    var showEmpty = arg2;
    var width = arg3;
    var scale = arg4;
    var out = [];
    var n = 0;
    
    if (variable_global_exists("enemy_desc") && scr_bs_is_map(global.enemy_desc))
    {
        var desc = ds_map_find_value(global.enemy_desc, key);
        
        if (!is_string(desc) || desc == "")
            desc = ds_map_find_value(global.enemy_desc, scr_bs_at(keys, 0, ""));
        
        if (is_string(desc) && desc != "" && desc != key)
        {
            var descLines = scr_bs_wrap(desc, width, scale);
            var descCount = array_length(descLines);
            
            for (var d = 0; d < descCount; d++)
            {
                out[n] = [3, descLines[d], ""];
                n++;
            }
        }
    }
    
    var sectionNames = [scr_bs_t("sec_overview"), scr_bs_t("sec_defense"), scr_bs_t("sec_offense"), scr_bs_t("sec_resistances"), scr_bs_t("sec_attributes"), scr_bs_t("sec_other")];
    var listSep = scr_bs_t("list_sep");
    var sections = [[], [], [], [], [], []];
    var used = ds_map_create();
    var defs = scr_bs_stat_defs();
    var defCount = array_length(defs);
    var bodyParts = "";
    
    for (var i = 0; i < defCount; i++)
    {
        var def = defs[i];
        var colName = scr_bs_at(def, 0, "");
        var col = ds_map_find_value(bs_cols, colName);
        
        if (is_undefined(col))
            continue;
        
        ds_map_set(used, colName, 1);
        var raw = scr_bs_cell(row, col);
        var fmt = scr_bs_at(def, 4, 0);
        
        if (fmt == 6)
        {
            var partDigits = string_digits(raw);
            
            if (partDigits != "" && real(partDigits) != 0)
                bodyParts += (((bodyParts == "") ? "" : listSep) + scr_bs_t_or("lbl_" + colName, scr_bs_at(def, 2, colName)));
        }
        else if (raw == "" && !showEmpty)
        {
        }
        else
        {
            var attrKey = scr_bs_at(def, 3, "");
            
            if (attrKey == "")
                attrKey = colName;
            
            var sec = clamp(scr_bs_at(def, 1, 5), 0, 5);
            var secRows = sections[sec];
            secRows[array_length(secRows)] = [1, scr_bs_label(scr_bs_t_or("lbl_" + colName, scr_bs_at(def, 2, colName)), attrKey), scr_bs_value(raw, fmt, colName)];
            sections[sec] = secRows;
        }
    }
    
    if (bodyParts != "")
    {
        var otherRows = sections[5];
        otherRows[array_length(otherRows)] = [1, scr_bs_t("lbl_body_parts"), bodyParts];
        sections[5] = otherRows;
    }
    
    var colName2 = ds_map_find_first(bs_cols);
    var colCount = ds_map_size(bs_cols);
    
    for (var c = 0; c < colCount; c++)
    {
        if (is_string(colName2) && !ds_map_exists(used, colName2) && colName2 != "name" && colName2 != "ID" && colName2 != "Checksum" && colName2 != "achievement")
        {
            var raw2 = scr_bs_cell(row, ds_map_find_value(bs_cols, colName2));
            
            if (raw2 != "" || showEmpty)
            {
                var extraRows = sections[5];
                extraRows[array_length(extraRows)] = [1, scr_bs_label(scr_bs_title(string_replace_all(colName2, "_", " ")), colName2), scr_bs_value(raw2, 0, colName2)];
                sections[5] = extraRows;
            }
        }
        
        colName2 = ds_map_find_next(bs_cols, colName2);
    }
    
    ds_map_destroy(used);
    
    for (var s = 0; s < 6; s++)
    {
        var list = sections[s];
        var listCount = array_length(list);
        
        if (listCount == 0)
            continue;
        
        out[n] = [0, sectionNames[s], ""];
        n++;
        
        for (var j = 0; j < listCount; j++)
        {
            out[n] = list[j];
            n++;
        }
    }
    
    var skillText = "";
    
    if (scr_bs_is_map(bs_static))
    {
        var staticText = ds_map_find_value(bs_static, objName);
        
        if (is_string(staticText))
            skillText = staticText;
    }
    
    var seenText = ds_map_find_value(bs_skills, key);
    
    if (is_string(seenText) && seenText != "")
        skillText = (skillText == "") ? seenText : (skillText + "," + seenText);
    
    out[n] = [0, scr_bs_t("sec_abilities"), ""];
    n++;
    var skillKeys = scr_bs_split(skillText, ",", true);
    var skillCount = array_length(skillKeys);
    var shown = ds_map_create();
    
    for (var k = 0; k < skillCount; k++)
    {
        var sk = string_trim(string(skillKeys[k]));
        
        if (sk == "" || ds_map_exists(shown, sk))
            continue;
        
        ds_map_add(shown, sk, 1);
        var info = scr_bs_skill_info(sk, "");
        out[n] = [4, scr_bs_at(info, 1, sk), sk];
        n++;
        out[n] = [5, scr_bs_at(info, 3, ""), sk];
        n++;
    }
    
    if (ds_map_size(shown) == 0)
    {
        out[n] = [3, scr_bs_t("none_listed"), ""];
        n++;
    }
    
    ds_map_destroy(shown);
    return out;
}
