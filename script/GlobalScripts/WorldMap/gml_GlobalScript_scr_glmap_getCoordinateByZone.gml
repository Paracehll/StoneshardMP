function scr_glmap_getCoordinateByZone(arg0, arg1 = scr_glmap_createFilter())
{
    var zone = layer_tilemap_get_id(layer_get_id(arg0));
    var coordList = __dsDebuggerListCreate();
    var DungeonCoordGrid = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    
    for (var _x = 0; _x < global.worldWidth; _x++)
    {
        for (var _y = 0; _y < global.worldHeight; _y++)
        {
            if (tilemap_get(zone, _x, _y) == 1)
                ds_list_add(coordList, [_x, _y]);
            
            if (tilemap_get(zone, _x, _y) == 2)
                ds_grid_set(DungeonCoordGrid, _x, _y, 1);
        }
    }
    
    var rnd = irandom_range(0, ds_list_size(coordList) - 1);
    var randomCoord = ds_list_find_value(coordList, rnd);
    var newCoord = new Vector2(randomCoord[0], randomCoord[1]);
    coordList = __dsDebuggerListDestroy(coordList);
    o_globalmap_controller.AddZoneGrid(arg0, DungeonCoordGrid);
    return newCoord;
}
