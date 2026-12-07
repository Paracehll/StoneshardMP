function scr_glmap_openLocation(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (!scr_globaltile_get("isOpen", arg0, arg1, false))
    {
        var _tileType = scr_globaltile_get("Type", arg0, arg1, "N/A");
        var _tileSubtype = scr_globaltile_get("Subtype", arg0, arg1, "N/A");
        var _tileClass = scr_globaltile_get("Class", arg0, arg1, "N/A");
        
        switch (_tileType)
        {
            case "Settlement":
                scr_characterStatsUpdateAdd("visitTowns", 1);
                var _timestamp = scr_timeGetTimestamp();
                scr_globaltile_set("VisitTime", _timestamp, arg0, arg1);
                achivmentTravellingSalesmanSolution();
                break;
            
            case "Dungeon":
                scr_characterStatsUpdateAdd("visitDungeons", 1);
                break;
            
            case "PointOfInterest":
                switch (_tileSubtype)
                {
                    case "Monster":
                    case "Animal":
                        scr_characterStatsUpdateAdd("visitDens", 1);
                        break;
                    
                    case "Camp":
                        scr_characterStatsUpdateAdd("visitCamps", 1);
                        break;
                    
                    case "Location":
                        scr_characterStatsUpdateAdd("visitPOI", 1);
                        break;
                }
        }
        
        scr_characterStatsUpdateAdd("visitTiles", 1);
        scr_globaltile_set("isOpen", true, arg0, arg1);
        scr_globalmapRumorDelete(arg0, arg1);
        scr_perkTriggerCall(UnknownEnum.Value_11, arg0, arg1, _tileType, _tileSubtype, _tileClass);
        
        if (_tileClass != "RoadCart" && _tileClass != "RoadAltar")
            scr_actionsLogXP("newLocation", [scr_colorTextStringColorTagApply(scr_glmap_getTitle(arg0, arg1), "~w~")], scr_get_XP(50));
    }
}

enum UnknownEnum
{
    Value_11 = 11
}
