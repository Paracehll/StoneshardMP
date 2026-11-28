function scr_glmap_getTitleKey(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _rumorKey = scr_globaltile_get("RumorKey", arg0, arg1, "N/A");
    
    if (_rumorKey != "N/A")
        return scr_globaltile_get("RumorTitleKey", arg0, arg1, _rumorKey);
    
    var _tileKey = scr_globaltile_get("TitleKey", arg0, arg1, "N/A");
    
    if (_tileKey != "N/A")
        return _tileKey;
    
    var _titleKey = "N/A";
    var _tileType = scr_globaltile_get("Type", arg0, arg1, "N/A");
    var _tileSubtype = scr_globaltile_get("Subtype", arg0, arg1, "N/A");
    var _tileIsOpen = scr_globaltile_get("isOpen", arg0, arg1, false);
    var _tileFogExists = scr_globalmapFogExists(arg0, arg1);
    var _tilePaperExists = scr_globalmapPaperExists(arg0, arg1, true);
    
    switch (_tileType)
    {
        case "Settlement":
            if (_tilePaperExists || _tileIsOpen || !_tileFogExists)
            {
                var _tileLocation = scr_globaltile_get("Location", arg0, arg1, "N/A");
                
                if (_tileLocation == "Brynn")
                    _titleKey = string_replace(scr_globaltile_get("room_type", arg0, arg1), "r_", "");
                else
                    _titleKey = _tileLocation;
            }
            
            break;
        
        case "PointOfInterest":
            if (scr_glmap_isHiddenPOI(arg0, arg1))
            {
                if (_tileIsOpen)
                    _titleKey = scr_globaltile_get("Location", arg0, arg1, "N/A");
                else
                    _titleKey = scr_glmap_getTitleKeyBiome(arg0, arg1);
            }
            else
            {
                switch (_tileSubtype)
                {
                    case "Location":
                        if (_tilePaperExists || _tileIsOpen)
                            _titleKey = scr_globaltile_get("Location", arg0, arg1, "N/A");
                        else
                            _titleKey = scr_glmap_getTitleKeyBiome(arg0, arg1);
                        
                        break;
                    
                    case "Camp":
                        if (_tileIsOpen && !_tileFogExists)
                            _titleKey = "Camp";
                        else
                            _titleKey = scr_glmap_getTitleKeyBiome(arg0, arg1);
                        
                        break;
                    
                    default:
                        if (_tileIsOpen && !_tileFogExists)
                            _titleKey = scr_globaltile_get("Class", arg0, arg1, "N/A");
                        else
                            _titleKey = scr_glmap_getTitleKeyBiome(arg0, arg1);
                        
                        break;
                }
            }
            
            break;
        
        case "Dungeon":
            if (_tileSubtype == "Cave")
            {
                if (_tileIsOpen)
                    _titleKey = scr_globaltile_dungeon_get("dungeon_key", arg0, arg1, "N/A");
                else
                    _titleKey = scr_glmap_getTitleKeyBiome(arg0, arg1);
            }
            else
            {
                _titleKey = scr_globaltile_dungeon_get("dungeon_key", arg0, arg1, "N/A");
            }
            
            break;
        
        case "Wild":
        case "RandomEncounter":
            _titleKey = scr_glmap_getTitleKeyBiome(arg0, arg1);
            break;
    }
    
    return _titleKey;
}
