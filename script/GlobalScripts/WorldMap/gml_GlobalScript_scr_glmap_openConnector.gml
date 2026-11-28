function scr_glmap_openConnector(arg0, arg1, arg2)
{
    var glGrid = global.terrainGrid;
    
    if (is_struct(arg2))
        arg2 = scr_glmap_getDirection(arg2);
    
    var gTile = ds_grid_get(glGrid, arg0, arg1);
    var roadConnectror = array_get(ds_map_find_value(gTile, "Road"), UnknownEnum.Value_3);
    
    if (__is_undefined(array_get(ds_map_find_value(gTile, "Road"), UnknownEnum.Value_3)))
        exit;
    
    array_set(roadConnectror, arg2, true);
    
    switch (arg2)
    {
        case UnknownEnum.Value_0:
            array_set(ds_map_find_value(ds_grid_get(glGrid, arg0, arg1), "Road"), UnknownEnum.Value_1, true);
            break;
        
        case UnknownEnum.Value_1:
            array_set(ds_map_find_value(ds_grid_get(glGrid, arg0, arg1), "Road"), UnknownEnum.Value_2, true);
            break;
        
        case UnknownEnum.Value_2:
            array_set(ds_map_find_value(ds_grid_get(glGrid, arg0 + 1, arg1), "Road"), UnknownEnum.Value_2, true);
            break;
        
        case UnknownEnum.Value_3:
            array_set(ds_map_find_value(ds_grid_get(glGrid, arg0, arg1 + 1), "Road"), UnknownEnum.Value_1, true);
            break;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
