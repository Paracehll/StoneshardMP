function scr_glmap_getDescriptionKey(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _rumorKey = scr_globaltile_get("RumorKey", arg0, arg1, "N/A");
    
    if (_rumorKey != "N/A")
        return scr_globaltile_get("RumorDescriptionKey", arg0, arg1, _rumorKey);
    
    var _tileKey = scr_globaltile_get("DescriptionKey", arg0, arg1, "N/A");
    
    if (_tileKey != "N/A")
        return _tileKey;
    
    var _descriptionKey = "N/A";
    var _tileType = scr_globaltile_get("Type", arg0, arg1, "N/A");
    var _tileIsOpen = scr_globaltile_get("isOpen", arg0, arg1, false);
    var _tileFogExists = scr_globalmapFogExists(arg0, arg1);
    var _tilePaperExists = scr_globalmapPaperExists(arg0, arg1, true);
    
    switch (_tileType)
    {
        case "Settlement":
            if (_tileIsOpen && !_tileFogExists)
            {
                var _tileLocation = scr_globaltile_get("Location", arg0, arg1, "N/A");
                
                if (_tileLocation == "Brynn")
                    _descriptionKey = string_replace(scr_globaltile_get("room_type", arg0, arg1), "r_", "");
                else
                    _descriptionKey = _tileLocation;
            }
            
            break;
        
        case "PointOfInterest":
            var _tileSubtype = scr_globaltile_get("Subtype", arg0, arg1, "N/A");
            
            switch (_tileSubtype)
            {
                case "Location":
                    if (_tileIsOpen && !_tileFogExists)
                        _descriptionKey = scr_globaltile_get("Location", arg0, arg1, "N/A");
                    
                    break;
                
                case "Camp":
                    if (_tileIsOpen && !_tileFogExists)
                        _descriptionKey = "Camp";
                    
                    break;
                
                default:
                    if (_tileIsOpen && !_tileFogExists)
                        _descriptionKey = scr_globaltile_get("Class", arg0, arg1, "N/A");
                    
                    break;
            }
            
            break;
        
        case "Dungeon":
            if (_tileIsOpen && !_tileFogExists)
                _descriptionKey = scr_globaltile_dungeon_get("dungeon_type", arg0, arg1, "N/A");
            
            break;
    }
    
    return _descriptionKey;
}
