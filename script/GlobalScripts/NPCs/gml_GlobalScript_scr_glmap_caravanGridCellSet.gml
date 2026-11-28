function scr_glmap_caravanGridCellSet(arg0, arg1, arg2 = undefined)
{
    var _grid = global.astarCaravanGrid;
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var glTileType = ds_map_find_value(glTile, "Type");
    var glTileSubtype = ds_map_find_value(glTile, "Subtype");
    var glTileLocation = ds_map_find_value(glTile, "Location");
    var glTileForest = ds_map_find_value(glTile, "Forest");
    var glTileWaterType = array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_0);
    var glTileRoadType = array_get(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_0);
    var _cell = 1000000;
    var _xx = arg0 * 3;
    var _yy = arg1 * 3;
    var hasCollision = false;
    
    if (ds_map_find_value(glTile, "Biome") == "Mount" || ds_map_find_value(glTile, "Collision"))
        hasCollision = true;
    
    var isHiddenPOI, hasFog, hasPaperMap;
    
    switch (arg2)
    {
        case true:
            hasFog = false;
            hasPaperMap = false;
            isHiddenPOI = false;
            break;
        
        case false:
            hasFog = true;
            hasPaperMap = true;
            isHiddenPOI = true;
            break;
        
        default:
            hasFog = scr_globalmapFogExists(arg0, arg1);
            hasPaperMap = scr_globalmapPaperExists(arg0, arg1);
            isHiddenPOI = scr_glmap_isHiddenPOI(arg0, arg1);
    }
    
    if (!hasCollision)
    {
        if (glTileForest == UnknownEnum.Value_0)
            _cell = 12;
        else
            _cell = 24;
        
        if (glTileLocation != "ruinedbrige01Steppe")
        {
            if (glTileType == "Settlement" || glTileType == "Dungeon")
                _cell = 1000000;
            
            if (glTileType == "PointOfInterest")
            {
                if (!isHiddenPOI && !hasFog && !hasPaperMap)
                    _cell = 1000000;
                
                if (glTileRoadType != "None")
                    _cell = 1000000;
            }
        }
        
        if (glTileWaterType != "None" && glTileWaterType != "River")
            _cell = 1000000;
        
        for (var _cx = 0; _cx < 3; _cx++)
        {
            for (var _cy = 0; _cy < 3; _cy++)
                astar_add_cell(_grid, _xx + _cx, _yy + _cy, _cell);
        }
        
        if (ds_map_find_value(glTile, "ShoreDirection") == "north" && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 - 1), "Water"), UnknownEnum.Value_0) != "None")
        {
            astar_add_cell(_grid, _xx, _yy - 1, 1000000);
            astar_add_cell(_grid, _xx + 1, _yy - 1, 1000000);
            astar_add_cell(_grid, _xx + 2, _yy - 1, 1000000);
        }
    }
    
    if (glTileWaterType == "River")
    {
        astar_add_cell(_grid, _xx + 1, _yy + 1, 1000000);
        
        if (array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_1))
        {
            astar_add_cell(_grid, _xx + 1, _yy, 1000000);
            astar_add_cell(_grid, _xx + 1, _yy - 1, 1000000);
        }
        
        if (array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_2))
        {
            astar_add_cell(_grid, _xx, _yy + 1, 1000000);
            astar_add_cell(_grid, _xx - 1, _yy + 1, 1000000);
        }
    }
    
    if (glTileRoadType != "None")
    {
        var _middleCell = 1;
        
        if (glTileType == "Dungeon" || glTileLocation == "BridgeCamp" || glTileLocation == "ruinedbrige01Steppe")
            _middleCell = 1000000;
        
        astar_add_cell(_grid, _xx + 1, _yy + 1, _middleCell);
        
        if (array_get(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_1))
        {
            astar_add_cell(_grid, _xx + 1, _yy, 1);
            astar_add_cell(_grid, _xx + 1, _yy - 1, 1);
        }
        
        if (array_get(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_2))
        {
            astar_add_cell(_grid, _xx, _yy + 1, 1);
            astar_add_cell(_grid, _xx - 1, _yy + 1, 1);
        }
    }
    else if (glTileType == "PointOfInterest")
    {
        if (!hasFog && !hasPaperMap)
            astar_add_cell(_grid, _xx + 1, _yy + 1, 1000000);
        else
            astar_add_cell(_grid, _xx + 1, _yy + 1, 99999);
    }
}

function scr_glmap_caravanGridSetTileWeight(arg0, arg1, arg2 = undefined, arg3 = undefined)
{
    var _grid = global.astarCaravanGrid;
    var _xx = arg0 * 3;
    var _yy = arg1 * 3;
    var _cell;
    
    if (arg2 == undefined)
    {
        var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
        var glTileForest = ds_map_find_value(glTile, "Forest");
        var glTileWaterType = array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_0);
        
        if (glTileForest == UnknownEnum.Value_0)
            _cell = 12;
        else
            _cell = 24;
        
        if (glTileWaterType != "None" && glTileWaterType != "River")
            _cell = 1000000;
    }
    else
    {
        _cell = arg2;
    }
    
    for (var _cx = 0; _cx < 3; _cx++)
    {
        for (var _cy = 0; _cy < 3; _cy++)
            astar_add_cell(_grid, _xx + _cx, _yy + _cy, _cell);
    }
    
    if (arg3 != undefined)
        astar_add_cell(_grid, _xx + 1, _yy + 1, arg3);
}

function scr_glmap_caravanGridSetWaterWeight(arg0, arg1)
{
    var _grid = global.astarCaravanGrid;
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var glTileWaterType = array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_0);
    
    if (glTileWaterType == "River")
    {
        var _xx = arg0 * 3;
        var _yy = arg1 * 3;
        var glTileBottomWater = ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 + 1), "Water");
        var _waterLeft = array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_2);
        var _waterTop = array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_1);
        var _waterRight = array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0 + 1, arg1), "Water"), UnknownEnum.Value_2);
        var _waterBottom = glTileBottomWater[UnknownEnum.Value_1] || (glTileBottomWater[UnknownEnum.Value_0] != "None" && glTileBottomWater[UnknownEnum.Value_0] != "River");
        
        if (_waterTop)
            astar_add_cell(_grid, _xx + 1, _yy, 1000000);
        
        if (_waterLeft)
            astar_add_cell(_grid, _xx, _yy + 1, 1000000);
        
        if (_waterRight)
            astar_add_cell(_grid, _xx + 2, _yy + 1, 1000000);
        
        if (_waterBottom)
            astar_add_cell(_grid, _xx + 1, _yy + 2, 1000000);
        
        astar_add_cell(_grid, _xx + 1, _yy + 1, 1000000);
    }
}

function scr_glmap_caravanGridSetRoadWeight(arg0, arg1, arg2 = 1)
{
    var _grid = global.astarCaravanGrid;
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var glTileRoadType = array_get(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_0);
    
    if (glTileRoadType != "None")
    {
        var _xx = arg0 * 3;
        var _yy = arg1 * 3;
        var _roadLeft = array_get(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_2);
        var _roadTop = array_get(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_1);
        var _roadRight = array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0 + 1, arg1), "Road"), UnknownEnum.Value_2);
        var _roadBottom = array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 + 1), "Road"), UnknownEnum.Value_1);
        
        if (_roadTop)
            astar_add_cell(_grid, _xx + 1, _yy, 1);
        
        if (_roadLeft)
            astar_add_cell(_grid, _xx, _yy + 1, 1);
        
        if (_roadRight)
            astar_add_cell(_grid, _xx + 2, _yy + 1, 1);
        
        if (_roadBottom)
            astar_add_cell(_grid, _xx + 1, _yy + 2, 1);
        
        astar_add_cell(_grid, _xx + 1, _yy + 1, arg2);
    }
}

function scr_glmap_caravanGridSetShore(arg0, arg1)
{
    var _waterDataArray = scr_globaltile_get("Water", arg0, arg1);
    var _waterType = is_array(_waterDataArray) ? _waterDataArray[UnknownEnum.Value_0] : "None";
    var _shoreDirection = scr_globaltile_get("ShoreDirection", arg0, arg1, "N/A");
    
    if (_waterType == "Sea" && _shoreDirection != "N/A")
    {
        var _caravanAstarGrid = global.astarCaravanGrid;
        var _astarGridX = arg0 * 3;
        var _astarGridY = arg1 * 3;
        
        switch (_shoreDirection)
        {
            case "north":
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 1, 12);
                break;
            
            case "south":
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 2, 12);
                break;
            
            case "west":
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 2, 12);
                break;
            
            case "east":
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 2, 12);
                break;
            
            case "NorthWest":
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 2, 12);
                break;
            
            case "NorthEast":
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 2, 12);
                break;
            
            case "NorthWestOutside":
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                break;
            
            case "NorthEastOutside":
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 1, 12);
                break;
            
            case "SouthWest":
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 2, 12);
                break;
            
            case "SouthEast":
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 2, 12);
                break;
            
            case "SouthWestOutside":
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 2, 12);
                break;
            
            case "SouthEastOutside":
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 1, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 1, _astarGridY + 2, 12);
                astar_add_cell(_caravanAstarGrid, _astarGridX + 2, _astarGridY + 2, 12);
                break;
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}
