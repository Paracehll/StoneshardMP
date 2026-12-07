function scr_glmap_isFreeTile(arg0, arg1, arg2)
{
    if (arg2 == -4)
        arg2 = scr_glmap_createFilter(-4);
    
    if (!scr_glmap_isInsideMapCoord(arg0, arg1))
        return false;
    
    var biomeFilter = arg2[UnknownEnum.Value_0];
    var minWilderness = arg2[UnknownEnum.Value_1];
    var encountSavezone = arg2[UnknownEnum.Value_2];
    var roadSavezone = arg2[UnknownEnum.Value_3];
    var waterSavezone = arg2[UnknownEnum.Value_4];
    var collisionSavezone = arg2[UnknownEnum.Value_5];
    var biomeSaveZone = arg2[UnknownEnum.Value_6];
    var decorSaveZone = arg2[UnknownEnum.Value_7];
    var mapZoneAvoid = arg2[UnknownEnum.Value_8];
    var isMinWilderness = true;
    var isEncountSavezone = true;
    var isRoadSavezone = true;
    var isWaterSavezone = true;
    var isCollisionSavezone = true;
    var isBiomeFilter = true;
    var isBiomeSaveZone = true;
    var isDecorSaveZone = true;
    var isMapZoneAvoid = true;
    
    function SimpleCheck(arg0, arg1, arg2, arg3, arg4 = -4)
    {
        if (arg3(arg0, arg1, arg4))
            return false;
        
        var _x = -arg2;
        
        while (_x <= arg2)
        {
            var _y = -arg2;
            
            while (_y <= arg2)
            {
                var _xx = arg0 + _x;
                var _yy = arg1 + _y;
                
                if (scr_glmap_isInsideMapCoord(_xx, _yy) && arg3(_xx, _yy, arg4))
                    return false;
                
                _y++;
            }
            
            _x++;
        }
        
        return true;
    }
    
    function GetWaterSavezone(arg0, arg1, arg2, arg3)
    {
        if (arg2 != -3 && arg2 != -14 && arg2 != -13 && arg2 != -11 && arg2 != -12)
        {
            var _x = -arg2;
            
            while (_x <= arg2)
            {
                var _y = -arg2;
                
                while (_y <= arg2)
                {
                    var _xx = arg0 + _x;
                    var _yy = arg1 + _y;
                    
                    if (scr_glmap_isInsideMapCoord(_xx, _yy) && scr_glmap_hasWater(_xx, _yy))
                    {
                        if (arg3 != -3)
                        {
                            if (arg3[0][UnknownEnum.Value_0] != "Shore")
                                return false;
                        }
                        else
                        {
                            return false;
                        }
                    }
                    
                    _y++;
                }
                
                _x++;
            }
        }
        else if (scr_glmap_hasWater(arg0, arg1))
        {
            var index = scr_glmap_findRiverTile(arg0, arg1);
            
            if (arg2 == -11 && index != 1)
                return false;
            
            if (arg2 == -12 && index != 0)
                return false;
            
            if (arg2 == -13 && index != 3)
                return false;
            
            if (arg2 == -14 && index != 4)
                return false;
        }
        else
        {
            return false;
        }
        
        return true;
    }
    
    function GetBiomeFilter(arg0, arg1, arg2)
    {
        if (arg2 != -3)
        {
            if (arg2[0][UnknownEnum.Value_0] != "Shore")
            {
                var biome = ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Biome");
                var filtersLength = array_length(arg2);
                
                for (var i = 0; i < filtersLength; i++)
                {
                    var filteredBiome = arg2[i];
                    var currentBiom = filteredBiome[UnknownEnum.Value_0];
                    var minForestWeight = filteredBiome[UnknownEnum.Value_1];
                    var forestWeight = ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest");
                    var forestFilter;
                    
                    if (minForestWeight == -3)
                        forestFilter = true;
                    else if (minForestWeight > UnknownEnum.Value_0)
                        forestFilter = forestWeight >= minForestWeight;
                    else
                        forestFilter = forestWeight <= UnknownEnum.Value_0;
                    
                    if (biome == currentBiom && forestFilter)
                        return true;
                }
                
                return false;
            }
            
            if (arg2[0][UnknownEnum.Value_0] == "Shore")
                return scr_glmap_hasShore(arg0, arg1);
        }
        
        return true;
    }
    
    if (mapZoneAvoid != "N/A")
    {
        var _zone = layer_tilemap_get_id(layer_get_id(mapZoneAvoid));
        var _borderX = global.borderOffsetPoint.x;
        var _borderY = global.borderOffsetPoint.y;
        var _tileX = arg0 + _borderX;
        var _tileY = arg1 + _borderY;
        
        if (_zone != -1)
        {
            if (tilemap_get(_zone, _tileX, _tileY) == 1)
            {
                isMapZoneAvoid = false;
                return false;
            }
        }
    }
    
    if (minWilderness > 0)
    {
        var wilderness = ds_map_find_value(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "SpawnerSettings"), "Wilderness");
        isMinWilderness = wilderness > minWilderness;
        
        if (!isMinWilderness)
            return false;
    }
    
    isBiomeFilter = GetBiomeFilter(arg0, arg1, biomeFilter);
    
    if (!isBiomeFilter)
        return false;
    
    if (biomeSaveZone > 0)
    {
        var invertBiome = scr_glmap_getInvertBiome(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Biome"));
        isBiomeSaveZone = SimpleCheck(arg0, arg1, biomeSaveZone, function(arg0, arg1, arg2)
        {
            return ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Biome") == arg2;
        }, invertBiome);
        
        if (!isBiomeSaveZone)
            return false;
    }
    
    isEncountSavezone = SimpleCheck(arg0, arg1, encountSavezone, scr_glmap_hasEncounter);
    
    if (!isEncountSavezone)
        return false;
    
    if (roadSavezone != -3)
    {
        isRoadSavezone = SimpleCheck(arg0, arg1, roadSavezone, scr_glmap_hasRoad);
        
        if (!isRoadSavezone)
            return false;
    }
    
    isCollisionSavezone = SimpleCheck(arg0, arg1, collisionSavezone, scr_glmap_hascollision);
    
    if (!isCollisionSavezone)
        return false;
    
    isWaterSavezone = GetWaterSavezone(arg0, arg1, waterSavezone, biomeFilter);
    
    if (!isWaterSavezone)
        return false;
    
    if (decorSaveZone != -3)
    {
        isDecorSaveZone = SimpleCheck(arg0, arg1, decorSaveZone, scr_glmap_hasDecor);
        
        if (!isDecorSaveZone)
            return false;
    }
    
    return isMinWilderness && isEncountSavezone && isRoadSavezone && isWaterSavezone && isCollisionSavezone && isBiomeFilter && isBiomeSaveZone && isDecorSaveZone && isMapZoneAvoid;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8
}
