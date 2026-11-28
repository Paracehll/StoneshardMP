function scr_glmap_removeForest(arg0, arg1)
{
    ds_map_set(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest", 0);
    ds_grid_set(global.glmapBatchGridPaperTree, arg0, arg1, -4);
    ds_grid_set(global.glmapBatchGridTree, arg0, arg1, -4);
    var _roomType = ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "room_type");
    
    switch (_roomType)
    {
        case "r_pineforest":
            ds_map_set(ds_grid_get(global.terrainGrid, arg0, arg1), "room_type", room_get_name(r_pinefield));
            break;
        
        case "r_snowforest":
            ds_map_set(ds_grid_get(global.terrainGrid, arg0, arg1), "room_type", room_get_name(r_snowfield));
            break;
        
        case "r_forest":
            ds_map_set(ds_grid_get(global.terrainGrid, arg0, arg1), "room_type", room_get_name(r_field));
            break;
    }
}

function scr_glmap_removeForestArea(arg0, arg1)
{
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            var newX = arg0 + i;
            var newY = arg1 + j;
            scr_glmap_removeForest(newX, newY);
        }
    }
    
    if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0 - 2, arg1), "Forest") > 0)
        scr_glmap_removeForest(arg0 - 2, arg1);
    
    if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0 + 2, arg1), "Forest") > 0)
        scr_glmap_removeForest(arg0 + 2, arg1);
    
    if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 - 2), "Forest") > 0)
        scr_glmap_removeForest(arg0, arg1 - 2);
    
    if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 + 2), "Forest") > 0)
        scr_glmap_removeForest(arg0, arg1 + 2);
}
