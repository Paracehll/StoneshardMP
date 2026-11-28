function scr_glmap_getDescription(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _descriptionKey = scr_glmap_getDescriptionKey(arg0, arg1);
    var _description = "N/A";
    
    if (_descriptionKey != "N/A")
    {
        if (scr_globalmapFogExists(arg0, arg1) && scr_globalmapPaperExists(arg0, arg1, true))
            _description = ds_map_find_value_ext(global.location_descriptions, _descriptionKey + "_paper", "N/A");
        
        if (_description == "N/A")
            _description = ds_map_find_value_ext(global.location_descriptions, _descriptionKey, "N/A");
        
        if (_description == "N/A")
        {
            var _npcLineData = ds_map_find_value_ext(global.npc_lines_map, _descriptionKey, -1);
            
            if (_npcLineData != -1)
                _description = scr_dialog_text_choose_gender(scr_actionsLogGetSymbol("openQuote") + string_replace_all(variable_struct_get(array_get(_npcLineData, 0), "line_text"), "\n", "\n\n") + scr_actionsLogGetSymbol("closeQuote"));
        }
    }
    
    return _description;
}
