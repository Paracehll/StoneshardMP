function scr_bs_build()
{
    if (!scr_bs_is_map(bs_track) && !scr_bs_track_init())
        return false;
    
    bs_lang = scr_bs_lang();
    bs_fam_names = [scr_bs_t("fam_all"), scr_bs_t("fam_undead"), scr_bs_t("fam_proselytes"), scr_bs_t("fam_brigands"), scr_bs_t("fam_beasts"), scr_bs_t("fam_other")];
    
    if (scr_bs_is_map(bs_skill_cache))
        ds_map_clear(bs_skill_cache);
    
    if (scr_bs_is_map(bs_pics))
        ds_map_clear(bs_pics);
    
    bs_tip_sig = "";
    bs_sel = -1;
    bs_variant = 0;
    var colId = ds_map_find_value(bs_cols, "ID");
    var colFaction = ds_map_find_value(bs_cols, "faction");
    var colTier = ds_map_find_value(bs_cols, "Tier");
    
    if (is_undefined(colId) || is_undefined(colFaction))
        return false;
    
    var tbl = global.enemy_balance_csv;
    var rowCount = array_length(tbl);
    var groups = ds_map_create();
    var ents = [];
    var entCount = 0;
    var subgroup = "";
    
    for (var r = 1; r < rowCount; r++)
    {
        var key = scr_bs_cell(r, 0);
        
        if (key == "")
            continue;
        
        if (string_char_at(key, 1) == "[")
        {
            var section = string_upper(string_trim(string_replace_all(string_replace_all(key, "[", ""), "]", "")));
            
            if (string_copy(section, 1, 4) == "TIER" || section == "OTHER" || section == "UNDEAD" || section == "PROSELYTES" || section == "BRIGANDS" || section == "BEASTS")
                subgroup = "";
            else
                subgroup = scr_bs_title(section);
            
            if (subgroup != "")
                subgroup = scr_bs_t_or("sub_" + subgroup, subgroup);
        }
        else if (string_copy(key, 1, 2) == "//")
        {
            subgroup = scr_bs_title(string_trim(string_delete(key, 1, 2)));
            subgroup = scr_bs_t_or("sub_" + subgroup, subgroup);
        }
        else if (!ds_map_exists(bs_track, key))
        {
        }
        else
        {
            var disp = scr_bs_name(key);
            var fam = scr_bs_family(scr_bs_cell(r, colFaction));
            
            if (disp == "" || fam == 0)
            {
            }
            else
            {
                var tierText = is_undefined(colTier) ? "" : string_digits(scr_bs_cell(r, colTier));
                var tierNum = (tierText == "") ? 0 : real(tierText);
                var objName = scr_bs_cell(r, colId);
                var groupKey = string(fam) + "|" + disp;
                var idx = ds_map_find_value(groups, groupKey);
                
                if (is_undefined(idx))
                {
                    ents[entCount] = [disp, fam, subgroup, tierNum, [key], [r], [], string_lower(disp), [objName]];
                    ds_map_add(groups, groupKey, entCount);
                    entCount++;
                }
                else
                {
                    var ent = ents[idx];
                    var keyList = ent[4];
                    var rowList = ent[5];
                    var objList = ent[8];
                    var n = array_length(keyList);
                    keyList[n] = key;
                    rowList[n] = r;
                    objList[n] = objName;
                    ents[idx][4] = keyList;
                    ents[idx][5] = rowList;
                    ents[idx][8] = objList;
                    
                    if (tierNum < ent[3])
                        ents[idx][3] = tierNum;
                }
            }
        }
    }
    
    ds_map_destroy(groups);
    
    for (var e = 0; e < entCount; e++)
    {
        var entry = ents[e];
        ents[e][6] = scr_bs_variant_labels(entry[4]);
    }
    
    for (var s1 = 1; s1 < entCount; s1++)
    {
        var cur = ents[s1];
        var curRank = (cur[1] * 100) + cur[3];
        var s2 = s1 - 1;
        
        while (s2 >= 0)
        {
            var prev = ents[s2];
            
            if (((prev[1] * 100) + prev[3]) <= curRank)
                break;
            
            ents[s2 + 1] = prev;
            s2--;
        }
        
        ents[s2 + 1] = cur;
    }
    
    bs_entries = ents;
    bs_fam_total = array_create(6, 0);
    
    for (var f = 0; f < entCount; f++)
    {
        var famIdx = scr_bs_at(ents[f], 1, 5);
        bs_fam_total[famIdx] += 1;
        bs_fam_total[0] += 1;
    }
    
    if (scr_bs_is_map(bs_static))
        ds_map_destroy(bs_static);
    
    bs_static = ds_map_create();
    var skillData = scr_bs_skill_data();
    var dataCount = array_length(skillData);
    
    for (var d = 0; d < dataCount; d++)
    {
        var line = string(skillData[d]);
        var bar = string_pos("|", line);
        
        if (bar > 1)
            ds_map_set(bs_static, string_copy(line, 1, bar - 1), string_delete(line, 1, bar));
    }
    
    bs_built = true;
    bs_list_sig = "";
    bs_detail_sig = "";
    bs_count_ver = -1;
    return true;
}
