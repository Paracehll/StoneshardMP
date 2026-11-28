function scr_glmap_getTitle(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _titleKey = scr_glmap_getTitleKey(arg0, arg1);
    var _title = "N/A";
    
    if (_titleKey != "N/A")
    {
        if (scr_globalmapFogExists(arg0, arg1) && scr_globalmapPaperExists(arg0, arg1, true))
            _title = ds_map_find_value_ext(global.location_titles, _titleKey + "_paper", "N/A");
        
        if (_title == "N/A")
            _title = ds_map_find_value_ext(global.location_titles, _titleKey, "N/A");
        
        if (_title == "N/A")
            _title = ds_map_find_value_ext(global.rumor_name, _titleKey, _titleKey);
    }
    
    return _title;
}
