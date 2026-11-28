function scr_journalRepCrimeCreate(arg0, arg1, arg2, arg3, arg4)
{
    var _crime = scr_guiCreateInteractive(arg0, 535, arg0.depth - 1, arg1, arg2);
    
    with (_crime)
    {
        var _key = "N/A";
        var _crowns = scr_globalFraction(arg4, "Penalty");
        var _days = scr_globalFraction(arg4, "Crime Status");
        var _space = scr_actionsLogGetSpace();
        
        switch (arg3)
        {
            case "wanted":
                _key = "o_db_crime_wanted";
                break;
            
            case "deadOrAlive":
                _key = "o_db_crime_dead_or_alive";
                break;
        }
        
        title = ds_map_find_value_ext(global.buff_name_text, _key, "N/A");
        description = ds_map_find_value_ext(global.buff_desc_text, _key, "N/A");
        description = string_replace_all(description, "/*fine*/", string(_crowns) + _space + scr_pluralFormChoose(_crowns, ds_list_find_value(global.other_hover, 56)));
        description = string_replace_all(description, "/*prison*/", string(_days) + _space + scr_pluralFormChoose(_days, ds_list_find_value(global.other_hover, 53)));
        modifierSpriteIndex = __asset_get_index("s_journal_rep_crime_" + arg3);
    }
    
    return _crime;
}
