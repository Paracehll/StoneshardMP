function scr_glmap_hasShore(arg0, arg1)
{
    if (array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Water"), UnknownEnum.Value_0) == "Sea")
    {
        var isWild = ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Type") == "Wild";
        var seaTile = scr_glmap_findSeaTile(arg0, arg1);
        
        if (isWild && seaTile != 255)
            return true;
    }
    
    return false;
}

enum UnknownEnum
{
    Value_0
}
