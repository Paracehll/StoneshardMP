function scr_bs_t(arg0)
{
    var key = string(arg0);
    var lang = scr_bs_lang();
    
    if (!variable_global_exists("bs_i18n_map") || !scr_bs_is_map(global.bs_i18n_map))
    {
        global.bs_i18n_map = ds_map_create();
        global.bs_i18n_lang = -1;
    }
    
    if (!variable_global_exists("bs_i18n_lang") || global.bs_i18n_lang != lang)
    {
        ds_map_clear(global.bs_i18n_map);
        var rows = scr_bs_i18n_data();
        var rowCount = array_length(rows);
        
        for (var r = 0; r < rowCount; r++)
        {
            var cells = scr_bs_split(string(rows[r]), ";", false);
            var cellCount = array_length(cells);
            
            if (cellCount < 3)
                continue;
            
            var txt = (lang < cellCount) ? string(cells[lang]) : "";
            
            if (txt == "")
                txt = string(cells[2]);
            
            ds_map_set(global.bs_i18n_map, string(cells[0]), txt);
        }
        
        global.bs_i18n_lang = lang;
    }
    
    var found = ds_map_find_value(global.bs_i18n_map, key);
    
    if (is_string(found))
        return found;
    
    return key;
}
