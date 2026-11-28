function scr_glmap_createObjects()
{
    for (var _x = 0; _x < global.worldWidth; _x++)
    {
        for (var _y = 0; _y < global.worldHeight; _y++)
        {
            var glTile = ds_grid_get(global.terrainGrid, _x, _y);
            
            if (!__is_undefined(ds_map_find_value(glTile, "ObjectList")))
            {
                var objList = ds_map_find_value(glTile, "ObjectList");
                
                for (var i = 0; i < ds_list_size(objList); i++)
                {
                    var obj = ds_list_find_value(objList, i);
                    instance_create_depth((_x * 52) + obj.x, (_y * 52) + obj.y, 0, obj.id);
                }
            }
        }
    }
}
