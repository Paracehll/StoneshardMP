function scr_journalRepSituationCreate(arg0, arg1, arg2, arg3, arg4 = 0)
{
    var _situation = scr_guiCreateInteractive(arg0, 7182, arg0.depth - 1, arg1, arg2);
    
    with (_situation)
    {
        title = ds_map_find_value_ext(global.rep_situation_titles, arg3, "N/A");
        effects = ds_map_find_value_ext(global.rep_situation_effects, arg3, "N/A");
        description = ds_map_find_value_ext(global.rep_situation_descriptions, arg3, "N/A");
        modifiersArray = scr_settlementSituationGetModifiers(arg3);
        modifierSpriteIndex = __asset_get_index("s_journal_situation_" + arg3);
        modifierImageIndex = arg4;
        var _i = 0;
        
        repeat (array_length(modifiersArray) / 2)
        {
            var _modifierKey = modifiersArray[_i];
            
            if (_modifierKey == "Grow_Spawn" || _modifierKey == "Spawn_Units")
                array_delete(modifiersArray, _i, 2);
            else
                _i += 2;
        }
    }
    
    return _situation;
}
