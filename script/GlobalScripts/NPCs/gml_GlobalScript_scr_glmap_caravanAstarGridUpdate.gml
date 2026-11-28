function scr_glmap_caravanAstarGridUpdate(arg0, arg1)
{
    var hasCollision = scr_glmap_hascollision(arg0, arg1);
    
    if (!hasCollision)
    {
        var _tileType = scr_globaltile_get("Type", arg0, arg1, "N/A");
        var _tileSubtype = scr_globaltile_get("Subtype", arg0, arg1, "N/A");
        var _tileIsOpen = scr_globaltile_get("isOpen", arg0, arg1, false);
        var _tileLocation = scr_globaltile_get("Location", arg0, arg1, "None");
        var _tileRoad = scr_globaltile_get("Road", arg0, arg1, ["None", "None", "None"]);
        var _tileFogExists = scr_globalmapFogExists(arg0, arg1);
        var _tilePaperExists = scr_globalmapPaperExists(arg0, arg1, true);
        var _tileRumorExists = scr_globalmapRumorExists(arg0, arg1);
        var _globalAstarX = arg0 * 3;
        var _globalAstarY = arg1 * 3;
        
        switch (_tileType)
        {
            case "Settlement":
                scr_glmap_caravanGridSetTileWeight(arg0, arg1, 1000000);
                scr_glmap_caravanGridSetWaterWeight(arg0, arg1);
                scr_glmap_caravanGridSetRoadWeight(arg0, arg1);
                scr_glmap_caravanGridSetShore(arg0, arg1);
                break;
            
            case "PointOfInterest":
                switch (_tileSubtype)
                {
                    case "Location":
                        if (!_tileFogExists || _tileRumorExists || (_tilePaperExists && !scr_glmap_isHiddenPOI(arg0, arg1)))
                        {
                            if (_tileLocation != "ruinedbrige01Steppe")
                                scr_glmap_caravanGridSetTileWeight(arg0, arg1, 1000000, 1000000);
                            else
                                scr_glmap_caravanGridSetTileWeight(arg0, arg1);
                            
                            scr_glmap_caravanGridSetWaterWeight(arg0, arg1);
                            scr_glmap_caravanGridSetRoadWeight(arg0, arg1);
                            scr_glmap_caravanGridSetShore(arg0, arg1);
                        }
                        else
                        {
                            var _cell = undefined;
                            
                            if (_tileRoad[UnknownEnum.Value_0] != "None" && _tileLocation != "ruinedbrige01Steppe")
                                _cell = 1000000;
                            
                            scr_glmap_caravanGridSetTileWeight(arg0, arg1, _cell, _cell);
                            scr_glmap_caravanGridSetWaterWeight(arg0, arg1);
                            scr_glmap_caravanGridSetRoadWeight(arg0, arg1);
                            scr_glmap_caravanGridSetShore(arg0, arg1);
                        }
                        
                        break;
                    
                    case "Camp":
                    case "Monster":
                    case "Animal":
                        if (!_tileFogExists || _tileRumorExists)
                        {
                            scr_glmap_caravanGridSetTileWeight(arg0, arg1, undefined, 1000000);
                            scr_glmap_caravanGridSetWaterWeight(arg0, arg1);
                            scr_glmap_caravanGridSetRoadWeight(arg0, arg1);
                            scr_glmap_caravanGridSetShore(arg0, arg1);
                        }
                        else
                        {
                            scr_glmap_caravanGridSetTileWeight(arg0, arg1);
                            scr_glmap_caravanGridSetWaterWeight(arg0, arg1);
                            scr_glmap_caravanGridSetRoadWeight(arg0, arg1);
                            scr_glmap_caravanGridSetShore(arg0, arg1);
                        }
                        
                        break;
                }
                
                break;
            
            case "Dungeon":
                if (_tileSubtype != "Cave")
                {
                    scr_glmap_caravanGridSetTileWeight(arg0, arg1, 1000000);
                }
                else
                {
                    var _cell = (!_tileFogExists || _tileRumorExists) ? 1000000 : undefined;
                    scr_glmap_caravanGridSetTileWeight(arg0, arg1, undefined, _cell);
                    scr_glmap_caravanGridSetWaterWeight(arg0, arg1);
                    scr_glmap_caravanGridSetRoadWeight(arg0, arg1);
                    scr_glmap_caravanGridSetShore(arg0, arg1);
                }
                
                break;
            
            case "Wild":
            case "RandomEncounter":
                scr_glmap_caravanGridSetTileWeight(arg0, arg1);
                scr_glmap_caravanGridSetWaterWeight(arg0, arg1);
                scr_glmap_caravanGridSetRoadWeight(arg0, arg1);
                scr_glmap_caravanGridSetShore(arg0, arg1);
                
                if (arg0 == 10 && arg1 == 39)
                {
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 1, _globalAstarY + 2, 1000000);
                }
                else if (arg0 == 10 && arg1 == 40)
                {
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 1, _globalAstarY, 1000000);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX, _globalAstarY + 1, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 2, _globalAstarY + 1, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX, _globalAstarY + 2, 1000000);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 2, _globalAstarY + 2, 1000000);
                }
                else if (arg0 == 21 && arg1 == 31)
                {
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 1, _globalAstarY + 2, 12);
                }
                else if (arg0 == 22 && arg1 == 31)
                {
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 1, _globalAstarY + 2, 1000000);
                }
                else if (arg0 == 22 && arg1 == 32)
                {
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX, _globalAstarY, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 1, _globalAstarY, 1000000);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 2, _globalAstarY, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX, _globalAstarY + 1, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 1, _globalAstarY + 1, 1000000);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 2, _globalAstarY + 1, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX, _globalAstarY + 2, 1000000);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 1, _globalAstarY + 2, 1000000);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 2, _globalAstarY + 2, 1000000);
                }
                else if (arg0 == 27 && arg1 == 39)
                {
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX, _globalAstarY, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 1, _globalAstarY, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 2, _globalAstarY, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX, _globalAstarY + 1, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 1, _globalAstarY + 1, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 2, _globalAstarY + 1, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX, _globalAstarY + 2, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 1, _globalAstarY + 2, 12);
                    astar_add_cell(global.astarCaravanGrid, _globalAstarX + 2, _globalAstarY + 2, 12);
                }
                
                break;
            
            default:
                scr_glmap_caravanGridCellSet(arg0, arg1);
                break;
        }
        
        if (_tileLocation == "BridgeCamp" || _tileLocation == "ruinedbrige01Steppe")
            scr_glmap_caravanGridSetRoadWeight(arg0, arg1, 1000000);
    }
}

enum UnknownEnum
{
    Value_0
}
