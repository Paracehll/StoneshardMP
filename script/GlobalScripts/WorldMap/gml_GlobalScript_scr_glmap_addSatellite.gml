function scr_glmap_addSatellite(arg0, arg1, arg2)
{
    var gridX = arg0 div 52;
    var gridY = arg1 div 52;
    var failCount = 0;
    var tileCoord;
    
    if (arg2.location == "Mill" || arg2.location == "Winery")
    {
        var parentRoadConnector = array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY), "Road"), UnknownEnum.Value_3);
        var isFreePlace;
        
        do
        {
            if (failCount > 20)
            {
                __show_debug_message("Sattelite <" + string(arg2.location) + "> couldn't be created");
                exit;
            }
            
            var isFreeDirection = true;
            var _direction = scr_glmap_getVector(irandom(3));
            tileCoord = new Vector2(gridX + _direction.x, gridY + _direction.y);
            gTile = ds_grid_get(global.terrainGrid, tileCoord.x, tileCoord.y);
            
            for (var i = 0; i < array_length(parentRoadConnector); i++)
            {
                if (i == scr_glmap_getDirection(_direction))
                    isFreeDirection = parentRoadConnector[i] && arg2.roadConnector[3 - i];
            }
            
            isFreePlace = scr_glmap_isFreeTile(tileCoord.x, tileCoord.y, scr_glmap_createFilter(-3, 0, 0, 0, 0, 0)) && isFreeDirection;
            failCount++;
        }
        until (isFreePlace);
    }
    else
    {
        tileCoord = new Vector2(gridX, gridY);
    }
    
    if (arg2.location == "BrynnSuburbs")
        tileCoord = new Vector2(gridX, gridY - 1);
    
    if (arg2.location == "DecrepitManor")
        tileCoord = new Vector2(gridX - 1, gridY);
    
    if (arg2.location == "Plantation")
        tileCoord = new Vector2(gridX + 2, gridY);
    
    var gTile = ds_grid_get(global.terrainGrid, tileCoord.x, tileCoord.y);
    ds_map_add(gTile, "Owner", arg2.owner);
    scr_glmap_addEncounter(tileCoord.x * 52, tileCoord.y * 52, arg2);
    scr_glmap_setWildernessSattelite(tileCoord.x, tileCoord.y, 3);
}

enum UnknownEnum
{
    Value_3 = 3
}
