function scr_glmap_getMarkKey(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _rumorKey = scr_globaltile_get("RumorKey", arg0, arg1, "N/A");
    
    if (_rumorKey != "N/A")
        return scr_globaltile_get("RumorMarkKey", arg0, arg1, "Unknown");
    
    var _tileKey = scr_globaltile_get("MarkKey", arg0, arg1, "N/A");
    
    if (_tileKey != "N/A")
        return _tileKey;
    
    var _markKey = "N/A";
    var _tileType = scr_globaltile_get("Type", arg0, arg1, "N/A");
    var _tileIsOpen = scr_globaltile_get("isOpen", arg0, arg1, false);
    var _tileFogExists = scr_globalmapFogExists(arg0, arg1);
    var _tilePaperExists = scr_globalmapPaperExists(arg0, arg1, true);
    
    switch (_tileType)
    {
        case "Dungeon":
            if (_tileIsOpen)
            {
                var _tileSubtype = scr_globaltile_get("Subtype", arg0, arg1, "N/A");
                
                switch (_tileSubtype)
                {
                    case "Cave":
                        _markKey = "VenemistCamp";
                        break;
                }
            }
            else if (scr_globalmapFogGet(arg0, arg1) == 1)
            {
                _markKey = "Unknown";
            }
            
            break;
        
        case "PointOfInterest":
            if (_tileIsOpen)
            {
                var _tileSubtype = scr_globaltile_get("Subtype", arg0, arg1, "N/A");
                
                switch (_tileSubtype)
                {
                    case "Camp":
                        _markKey = "Camp";
                        break;
                    
                    case "Monster":
                        _markKey = "Monster";
                        break;
                    
                    case "Animal":
                        _markKey = scr_globaltile_get("Class", arg0, arg1, "N/A");
                        break;
                    
                    case "Location":
                        switch (scr_globaltile_get("Location", arg0, arg1, "N/A"))
                        {
                            case "FuneralCave":
                                _markKey = "VenemistCamp";
                                break;
                            
                            case "LeifCamp":
                                _markKey = "Camp";
                                break;
                            
                            case "ForestHut":
                                _markKey = "Camp";
                                break;
                            
                            case "VineyardThiefCamp":
                                _markKey = "Camp";
                                break;
                        }
                        
                        break;
                }
            }
            else if (scr_globalmapFogGet(arg0, arg1) == 1)
            {
                _markKey = "Unknown";
            }
            
            break;
        
        case "RandomEncounter":
            if (_tileIsOpen)
                _markKey = scr_globaltile_get("Class", arg0, arg1, "N/A");
            else if (scr_globalmapFogGet(arg0, arg1) == 1)
                _markKey = "Unknown";
            
            break;
    }
    
    return _markKey;
}
