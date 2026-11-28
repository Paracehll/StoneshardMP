function scr_bs_value(arg0, arg1, arg2)
{
    var raw = string(arg0);
    var fmt = arg1;
    var colName = string(arg2);
    var isEmpty = raw == "";
    
    switch (fmt)
    {
        case 1:
            if (isEmpty)
                return scr_bs_t("no");
            
            var digits = string_digits(raw);
            return (digits != "" && real(digits) != 0) ? scr_bs_t("yes") : scr_bs_t("no");
        
        case 2:
            if (isEmpty)
                return "-";
            
            var wordCol = (colName == "category2") ? "category1" : colName;
            return scr_bs_t_or("v_" + wordCol + "_" + raw, scr_bs_title(raw));
        
        case 3:
            if (isEmpty)
                return "-";
            
            if (variable_global_exists("enemy_type") && scr_bs_is_map(global.enemy_type))
            {
                var typeText = ds_map_find_value(global.enemy_type, raw);
                
                if (is_string(typeText) && typeText != "")
                    return typeText;
            }
            
            return scr_bs_title(raw);
        
        case 4:
            if (isEmpty)
                return "-";
            
            if (variable_global_exists("enemy_faction") && scr_bs_is_map(global.enemy_faction))
            {
                var facText = ds_map_find_value(global.enemy_faction, raw);
                
                if (is_string(facText) && facText != "")
                    return facText;
            }
            
            return raw;
        
        case 5:
            var tierDigits = string_digits(raw);
            
            if (tierDigits == "")
                return "-";
            
            var tierNum = real(tierDigits);
            var tierText = string(tierNum);
            
            if (variable_global_exists("enemy_level") && is_real(global.enemy_level) && global.enemy_level >= 0 && ds_exists(global.enemy_level, ds_type_list) && tierNum < ds_list_size(global.enemy_level))
            {
                var danger = ds_list_find_value(global.enemy_level, tierNum);
                
                if (is_string(danger) && danger != "")
                    tierText += (" (" + danger + ")");
            }
            
            return tierText;
        
        case 7:
            if (isEmpty)
                return "-";
            
            if (variable_global_exists("consum_name") && scr_bs_is_map(global.consum_name))
            {
                var itemText = ds_map_find_value(global.consum_name, raw);
                
                if (is_string(itemText) && itemText != "")
                    return itemText;
            }
            
            return raw;
    }
    
    if (isEmpty)
        return "0";
    
    return raw;
}
