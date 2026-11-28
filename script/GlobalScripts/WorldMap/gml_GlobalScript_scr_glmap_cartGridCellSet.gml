function scr_glmap_cartGridCellSet(arg0, arg1)
{
    var _grid = global.astarCartGrid;
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var glTileRoadType = array_get(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_0);
    var _xx = arg0 * 3;
    var _yy = arg1 * 3;
    
    if (glTileRoadType != "None")
    {
        var glTileLocation = ds_map_find_value(glTile, "Location");
        var _middleCell = 1;
        
        if (glTileLocation == "ruinedbrige01Steppe")
            _middleCell = 1000000;
        
        astar_add_cell(_grid, _xx + 1, _yy + 1, _middleCell);
        var _roadLeft = array_get(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_2);
        var _roadTop = array_get(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_1);
        var _roadRight = array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0 + 1, arg1), "Road"), UnknownEnum.Value_2);
        var _roadBottom = array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 + 1), "Road"), UnknownEnum.Value_1);
        
        if (_roadTop)
        {
            astar_add_cell(_grid, _xx + 1, _yy, 1);
            
            if (_roadLeft)
                astar_add_cell(_grid, _xx, _yy, 12);
            
            if (_roadRight)
                astar_add_cell(_grid, _xx + 2, _yy, 12);
        }
        
        if (_roadLeft)
            astar_add_cell(_grid, _xx, _yy + 1, 1);
        
        if (_roadRight)
            astar_add_cell(_grid, _xx + 2, _yy + 1, 1);
        
        if (_roadBottom)
        {
            astar_add_cell(_grid, _xx + 1, _yy + 2, 1);
            
            if (_roadLeft)
                astar_add_cell(_grid, _xx, _yy + 2, 12);
            
            if (_roadRight)
                astar_add_cell(_grid, _xx + 2, _yy + 2, 12);
        }
        
        if (glTileLocation == "BridgeCamp")
            astar_add_cell(_grid, _xx, _yy + 1, 1000000);
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}
