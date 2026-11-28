function scr_caravanAppearancesCompatibility()
{
    if (__is_undefined(global.caravanAppearancesMap))
    {
        global.caravanAppearancesMap = __dsDebuggerMapCreate();
        ds_map_add_map(global.caravanDataMap, "appearancesMap", global.caravanAppearancesMap);
    }
    
    var _flagpoleDataMap = scr_caravanRoomEntitySaveDataGet("Flagpole");
    
    if (_flagpoleDataMap != -1)
    {
        var _spriteName = ds_map_find_value_ext(_flagpoleDataMap, "sprite_name", "N/A");
        var _appearanceKey = "N/A";
        
        switch (_spriteName)
        {
            case "s_flagcaravanBlank":
                _appearanceKey = "blank";
                break;
            
            case "s_flagcaravanWolf":
                _appearanceKey = "wolf";
                break;
            
            case "s_flagcaravanBear":
                _appearanceKey = "bear";
                break;
            
            case "s_flagcaravanOwl":
                _appearanceKey = "owl";
                break;
            
            case "s_flagcaravanHorse":
                _appearanceKey = "horse";
                break;
            
            case "s_flagcaravanLion":
                _appearanceKey = "lion";
                break;
            
            case "s_flagcaravanOx":
                _appearanceKey = "ox";
                break;
            
            case "s_flagcaravanBoar":
                _appearanceKey = "boar";
                break;
        }
        
        if (_appearanceKey != "N/A")
        {
            if (_appearanceKey != "blank")
            {
                scr_caravanAppearanceAdd("flag", _appearanceKey);
                scr_caravanAppearanceSet("flag", _appearanceKey);
            }
            
            ds_map_replace(_flagpoleDataMap, "sprite_name", "s_flag_caravan_" + _appearanceKey);
        }
    }
}
