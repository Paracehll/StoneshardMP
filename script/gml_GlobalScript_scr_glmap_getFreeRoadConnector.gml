function scr_glmap_getFreeRoadConnector(arg0, arg1)
{
    var roadConnector = array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Road"), UnknownEnum.Value_3);
    var roadPointArray = array_create();
    
    if (!__is_undefined(roadConnector))
    {
        for (var i = 0; i < array_length(roadConnector); i++)
        {
            if (roadConnector[i])
            {
                switch (i)
                {
                    case UnknownEnum.Value_0:
                        if (scr_glmap_isFreeTile(arg0, arg1 - 1, -4))
                            array_push(roadPointArray, new Vector2(0, -1));
                        
                        break;
                    
                    case UnknownEnum.Value_1:
                        if (scr_glmap_isFreeTile(arg0 - 1, arg1, -4))
                            array_push(roadPointArray, new Vector2(-1, 0));
                        
                        break;
                    
                    case UnknownEnum.Value_2:
                        if (scr_glmap_isFreeTile(arg0 + 1, arg1, -4))
                            array_push(roadPointArray, new Vector2(1, 0));
                        
                        break;
                    
                    case UnknownEnum.Value_3:
                        if (scr_glmap_isFreeTile(arg0, arg1 + 1, -4))
                            array_push(roadPointArray, new Vector2(0, 1));
                        
                        break;
                }
            }
        }
    }
    
    return roadPointArray;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
