function scr_glmap_destroyGrid()
{
    var globalGrid = global.terrainGrid;
    
    for (var _x = 0; _x < global.worldWidth; _x++)
    {
        for (var _y = 0; _y < global.worldHeight; _y++)
        {
            var glTile = ds_grid_get(global.terrainGrid, _x, _y);
            
            if (glTile == -1)
                continue;
            
            var spriteList = ds_map_find_value(glTile, "SpriteLayers");
            
            if (!__is_undefined(spriteList))
            {
                for (var i = 0; i < array_length(spriteList); i++)
                    __dsDebuggerListDestroy(spriteList[i]);
            }
            
            if (!__is_undefined(ds_map_find_value(glTile, "ObjectList")))
                __dsDebuggerListDestroy(ds_map_find_value(glTile, "ObjectList"));
            
            glTile = __dsDebuggerMapDestroy(glTile);
        }
    }
    
    global.terrainGrid = __dsDebuggerGridDestroy(global.terrainGrid);
    global.dungeons = __dsDebuggerListDestroy(global.dungeons);
    global.locationMap = __dsDebuggerMapDestroy(global.locationMap);
    global.locationMapType = __dsDebuggerMapDestroy(global.locationMapType);
    global.locationMapClass = __dsDebuggerMapDestroy(global.locationMapClass);
    global.locationMapSubtype = __dsDebuggerMapDestroy(global.locationMapSubtype);
    global.locationMapName = __dsDebuggerMapDestroy(global.locationMapName);
    global.uniqueElement = __dsDebuggerMapDestroy(global.uniqueElement);
    global.uniqueElementArhive = __dsDebuggerMapDestroy(global.uniqueElementArhive);
    global.astarCaravanGrid = astar_grid_destroy(global.astarCaravanGrid);
    global.astarCartGrid = astar_grid_destroy(global.astarCartGrid);
    global.settlementOwnerList = __dsDebuggerListDestroy(global.settlementOwnerList);
    global.roadCollisionGrid = astar_grid_destroy(global.roadCollisionGrid);
    global.globalMapInit = false;
}
