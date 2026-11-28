function scr_glmap_addObject(arg0, arg1, arg2)
{
    var _x = arg0 % 52;
    var _y = arg1 % 52;
    arg0 = arg0 div 52;
    arg1 = arg1 div 52;
    
    if (arg0 <= 0)
        arg0 = 0;
    
    if (arg1 <= 0)
        arg1 = 0;
    
    if (arg0 >= global.worldWidth)
        arg0 = global.worldWidth - 1;
    
    if (arg1 >= global.worldHeight)
        arg1 = global.worldHeight - 1;
    
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var objList = ds_map_find_value(glTile, "ObjectList");
    
    if (__is_undefined(objList))
    {
        objList = __dsDebuggerListCreate();
        ds_map_set(glTile, "ObjectList", objList);
    }
    
    var glObject = 
    {
        x: _x,
        y: _y,
        id: arg2
    };
    ds_list_add(objList, glObject);
}
