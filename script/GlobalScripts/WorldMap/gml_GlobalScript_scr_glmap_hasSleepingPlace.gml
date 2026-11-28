function scr_glmap_hasSleepingPlace(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _has = false;
    var _room = -4;
    var _isOpen = scr_globaltile_get("isOpen", arg0, arg1);
    
    if (_isOpen)
    {
        var _tileType = scr_globaltile_get("Type", arg0, arg1, "N/A");
        
        switch (_tileType)
        {
            case "Settlement":
                var _tileLocation = scr_globaltile_get("Location", arg0, arg1, "N/A");
                
                switch (_tileLocation)
                {
                    case "Osbrook":
                    case "Mannshire":
                    case "RottenWillow":
                    case "Homestead":
                    case "RoadsideInn":
                    case "TheDrunkenWoodsmanTavern":
                    case "RoadsideTower":
                    case "SouthernOutpost":
                    case "CoalBurners":
                        _has = true;
                        break;
                    
                    case "Winery":
                        _has = scr_npc_lines_vineyard_check_bed_unlocked();
                        break;
                    
                    case "NewOrchard":
                        _room = 514;
                        break;
                    
                    case "Mill":
                        _room = 118;
                        break;
                    
                    case "OsbrookBrewery":
                        _has = scr_globaltile_get("room_type", arg0, arg1, "N/A") == "r_OakenBreweryFree";
                        break;
                    
                    case "Brynn":
                        _has = scr_globaltile_get("room_type", arg0, arg1, "N/A") == "r_Brynn_NW";
                        break;
                }
                
                break;
            
            case "PointOfInterest":
                var _tileClass = scr_globaltile_get("Class", arg0, arg1, "N/A");
                
                switch (_tileClass)
                {
                    case "Camp":
                        _has = true;
                        break;
                    
                    case "VineyardThiefCamp":
                        _has = scr_dialogue_complete("__vineryThief_flag_killed") || scr_dialogue_complete("vineryThiefConfront06") || scr_dialogue_complete("vineryThiefFight00");
                        break;
                    
                    case "Location":
                        var _tileLocation = scr_globaltile_get("Location", arg0, arg1, "N/A");
                        
                        switch (_tileLocation)
                        {
                            case "FuneralCave":
                                _has = true;
                                break;
                            
                            default:
                                switch (_tileLocation)
                                {
                                    case "Leprosy":
                                        _room = 80;
                                        break;
                                    
                                    case "BanditRuins":
                                        _room = 82;
                                        break;
                                    
                                    case "AbandonedHomestead":
                                        _room = 253;
                                        break;
                                    
                                    case "LootedHomestead":
                                        _room = 348;
                                        break;
                                    
                                    case "BanditFarm":
                                        _room = 248;
                                        break;
                                    
                                    case "PlagueVillage":
                                        _room = 352;
                                        break;
                                    
                                    case "AbandonedWatermill":
                                        _room = 384;
                                        break;
                                    
                                    case "HuntersCabin":
                                        _room = 386;
                                        break;
                                }
                                
                                break;
                        }
                        
                        break;
                    
                    case "Sightseeing":
                        var _tileLocation = scr_globaltile_get("Location", arg0, arg1, "N/A");
                        
                        switch (_tileLocation)
                        {
                            case "RoadsideCemetery":
                                if (scr_globaltile_get("room_type", arg0, arg1) != room_get_name(r_RoadsideCemeteryMid_Desecrated))
                                    _has = !scr_timeIsFrozen() && scr_quest_get_progress("BlackTablet", "BlackTablet_Kill") == 1;
                                
                                break;
                        }
                        
                        break;
                }
                
                break;
        }
        
        if (_room != -4)
            _has = room == _room || scr_locationRoomExists(scr_locationGenerateTag(arg0, arg1), scr_locationRoomGenerateTagRoom(_room));
    }
    
    return _has;
}
