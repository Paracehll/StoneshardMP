function scr_glmap_findfreeRoad(arg0, arg1, arg2 = -3)
{
    var searchindex = -1;
    var roadCoord = undefined;
    var isHorizontalType = false;
    var isVerticalType = false;
    
    do
    {
        var stp = abs(searchindex);
        
        for (var i = searchindex; i < stp; i++)
        {
            for (var j = searchindex; j < stp; j++)
            {
                var newX = arg0 + i;
                var newY = arg1 + j;
                
                if ((i == 0 && j == 0) || newX <= 0 || newX > (global.worldWidth - 1) || newY <= 0 || newY > (global.worldHeight - 1))
                    continue;
                
                var isRoad;
                
                if (ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "Type") == "Wild")
                {
                    isRoad = scr_glmap_hasRoad(newX, newY);
                    
                    if (isRoad)
                    {
                        var roadIndex = scr_glmap_findRoadTile(newX, newY);
                        
                        switch (roadIndex)
                        {
                            case 0:
                            case 12:
                            case 13:
                                isHorizontalType = true;
                                isVerticalType = false;
                                break;
                            
                            case 2:
                            case 3:
                            case 4:
                            case 5:
                            case 6:
                            case 7:
                            case 8:
                            case 9:
                            case 10:
                                isHorizontalType = true;
                                isVerticalType = true;
                                break;
                            
                            case 1:
                            case 11:
                            case 14:
                                isHorizontalType = false;
                                isVerticalType = true;
                                break;
                        }
                        
                        if (arg2)
                            isRoad = isHorizontalType;
                        else
                            isRoad = isVerticalType;
                    }
                }
                else
                {
                    isRoad = false;
                }
                
                if (isRoad)
                {
                    roadCoord = new Vector2(newX, newY);
                    break;
                }
            }
        }
        
        searchindex--;
    }
    until (is_struct(roadCoord));
    
    return roadCoord;
}
