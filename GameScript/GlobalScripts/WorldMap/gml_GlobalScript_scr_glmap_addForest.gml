function scr_glmap_addForest(arg0, arg1)
{
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            var newX = arg0 + i;
            var newY = arg1 + j;
            
            if (i == 0 && j == 0)
            {
                if (ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "Forest") < 2)
                    ds_map_set(ds_grid_get(global.terrainGrid, newX, newY), "Forest", ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "Forest") + 2);
            }
            
            if (ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "Forest") == 0)
                ds_map_set(ds_grid_get(global.terrainGrid, newX, newY), "Forest", ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "Forest") + 1);
        }
    }
    
    if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0 - 2, arg1), "Forest") == 0)
        ds_map_set(ds_grid_get(global.terrainGrid, arg0 - 2, arg1), "Forest", ds_map_find_value(ds_grid_get(global.terrainGrid, arg0 - 2, arg1), "Forest") + 1);
    
    if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0 + 2, arg1), "Forest") == 0)
        ds_map_set(ds_grid_get(global.terrainGrid, arg0 + 2, arg1), "Forest", ds_map_find_value(ds_grid_get(global.terrainGrid, arg0 + 2, arg1), "Forest") + 1);
    
    if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 - 2), "Forest") == 0)
        ds_map_set(ds_grid_get(global.terrainGrid, arg0, arg1 - 2), "Forest", ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 - 2), "Forest") + 1);
    
    if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 + 2), "Forest") == 0)
        ds_map_set(ds_grid_get(global.terrainGrid, arg0, arg1 + 2), "Forest", ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 + 2), "Forest") + 1);
}
