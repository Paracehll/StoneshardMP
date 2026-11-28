function scr_glmap_closeConnector(arg0, arg1, arg2)
{
    var gTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var roadConnectror = array_get(ds_map_find_value(gTile, "Road"), UnknownEnum.Value_3);
    
    if (roadConnectror == -4)
        exit;
    
    arg2 = scr_glmap_getDirection(arg2);
    array_set(roadConnectror, arg2, false);
}

enum UnknownEnum
{
    Value_3 = 3
}
