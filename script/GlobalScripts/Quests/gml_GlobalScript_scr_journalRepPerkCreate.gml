function scr_journalRepPerkCreate(arg0, arg1, arg2, arg3, arg4, arg5 = 0)
{
    var _perkDigits = string_digits(arg3);
    var _perk = scr_guiCreateInteractive(arg0, 6756, arg0.depth - 1, arg1, arg2);
    
    with (_perk)
    {
        title = ds_map_find_value_ext(global.rep_perk_titles, arg3 + "_" + arg4, "N/A");
        
        if (title == "N/A")
            title = ds_map_find_value_ext(global.rep_perk_titles, arg3, "N/A");
        
        effects = ds_map_find_value_ext(global.rep_perk_effects, arg3 + "_" + arg4, "N/A");
        
        if (effects == "N/A")
            effects = ds_map_find_value_ext(global.rep_perk_effects, arg3, "N/A");
        
        description = ds_map_find_value_ext(global.rep_perk_descriptions, arg3 + "_" + arg4, "N/A");
        
        if (description == "N/A")
            description = ds_map_find_value_ext(global.rep_perk_descriptions, arg3, "N/A");
        
        modifierSpriteIndex = __asset_get_index("s_journal_rep_perk_" + arg3);
        modifierImageIndex = arg5;
        
        if (_perkDigits != "")
            stageNumber = real(_perkDigits);
    }
    
    return _perk;
}
