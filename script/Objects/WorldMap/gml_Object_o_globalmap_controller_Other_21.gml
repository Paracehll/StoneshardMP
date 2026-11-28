SetFilter = function(arg0 = -4, arg1 = -4, arg2 = -4, arg3 = -4, arg4 = -4, arg5 = -4, arg6 = -4)
{
    return [arg0, arg1, arg2, arg3, arg4, arg5, arg6];
};

IsFreeTile = function(arg0, arg1, arg2)
{
    if (!scr_glmap_isInsideMapCoord(arg0, arg1))
        return false;
    
    var biomeFilter = arg2[UnknownEnum.Value_0];
    var minWilderness = arg2[UnknownEnum.Value_1];
    var encountSavezone = arg2[UnknownEnum.Value_2];
    var roadSavezone = arg2[UnknownEnum.Value_3];
    var waterSavezone = arg2[UnknownEnum.Value_4];
    var collisionSavezone = arg2[UnknownEnum.Value_5];
    var biomeSaveZone = arg2[UnknownEnum.Value_6];
    var isMinWilderness = true;
    var isEncountSavezone = true;
    var isRoadSavezone = true;
    var isWaterSavezone = true;
    var isCollisionSavezone = true;
    var isBiomeFilter = true;
    var isBiomeSaveZone = true;
    
    SimpleCheck = function(arg0, arg1, arg2, arg3, arg4 = -4)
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
    };
    
    GetWaterSavezone = function(arg0, arg1, arg2, arg3)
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
    };
    
    GetBiomeFilter = function(arg0, arg1, arg2)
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
    };
    
    if (minWilderness != -4 && minWilderness > 0)
    {
        var wilderness = ds_map_find_value(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "SpawnerSettings"), "Wilderness");
        isMinWilderness = wilderness > minWilderness;
        
        if (!isMinWilderness)
            return false;
    }
    
    if (encountSavezone != -4)
    {
        isEncountSavezone = SimpleCheck(arg0, arg1, encountSavezone, scr_glmap_hasEncounter);
        
        if (!isEncountSavezone)
            return false;
    }
    
    if (roadSavezone != -4)
    {
        isRoadSavezone = SimpleCheck(arg0, arg1, roadSavezone, scr_glmap_hasRoad);
        
        if (!isRoadSavezone)
            return false;
    }
    
    if (waterSavezone != -4)
    {
        isWaterSavezone = GetWaterSavezone(arg0, arg1, waterSavezone, biomeFilter);
        
        if (!isWaterSavezone)
            return false;
    }
    
    if (collisionSavezone != -4)
    {
        isCollisionSavezone = SimpleCheck(arg0, arg1, collisionSavezone, scr_glmap_hascollision);
        
        if (!isCollisionSavezone)
            return false;
    }
    
    if (biomeFilter != -4)
    {
        isBiomeFilter = GetBiomeFilter(arg0, arg1, biomeFilter);
        
        if (!isBiomeFilter)
            return false;
    }
    
    if (biomeSaveZone != -4 && biomeSaveZone > 0)
    {
        var invertBiome = scr_glmap_getInvertBiome(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Biome"));
        isBiomeSaveZone = SimpleCheck(arg0, arg1, biomeSaveZone, function(arg0, arg1, arg2)
        {
            return ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Biome") == arg2;
        }, invertBiome);
        
        if (!isBiomeSaveZone)
            return false;
    }
    
    return isMinWilderness && isEncountSavezone && isRoadSavezone && isWaterSavezone && isCollisionSavezone && isBiomeFilter && isBiomeSaveZone;
};

BypassTheMap = function(arg0)
{
    for (var _x = 0; _x < global.worldWidth; _x++)
    {
        for (var _y = 0; _y < global.worldHeight; _y++)
            arg0(_x, _y);
    }
};

CreateObjects = function()
{
    BypassTheMap(function(arg0, arg1)
    {
        var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
        
        if (!__is_undefined(ds_map_find_value(glTile, "ObjectList")))
        {
            var objList = ds_map_find_value(glTile, "ObjectList");
            
            for (var i = 0; i < ds_list_size(objList); i++)
            {
                var obj = ds_list_find_value(objList, i);
                instance_create_depth((arg0 * 52) + obj.x, (arg1 * 52) + obj.y, 0, obj.id);
            }
        }
    });
};

ResizeGrid = function(arg0, arg1, arg2, arg3, arg4)
{
    var _xMod = 1;
    var _yMod = 1;
    var newWidth = ((arg2 - arg0) div _xMod) + 1;
    var newHeight = ((arg3 - arg1) div _xMod) + 1;
    arg0 = arg0 div _xMod;
    arg1 = arg1 div _xMod;
    arg2 = arg2 div _xMod;
    arg3 = arg3 div _xMod;
    
    if (arg4 == global.terrainGrid)
    {
        room_width = newWidth * 52;
        room_height = newHeight * 52;
    }
    
    ds_grid_set_grid_region(arg4, arg4, arg0, arg1, arg2, arg3, 0, 0);
    ds_grid_resize(arg4, newWidth, newHeight);
};

GetMobList = function(arg0)
{
    var npcSpawnMap = __dsDebuggerMapCreate();
    var mobArray = ["o_bear", "o_bison", "o_boar", "o_bunny", "o_deer_m", "o_deer_w", "o_fox", "o_hedgehog", "o_moose", "o_saiga_m", "o_saiga_w", "o_snake", "o_snowbunny", "o_squirrel", "o_wolf", "o_Bandit"];
    var size = array_length(mobArray);
    
    for (var i = 0; i < size; i++)
        ds_map_add(npcSpawnMap, mobArray[i], arg0);
    
    return npcSpawnMap;
};

AddZoneGrid = function(arg0, arg1)
{
    ds_list_add(zoneGridList, [arg0, arg1]);
};

GetZone = function(arg0)
{
    var size = ds_list_size(zoneGridList);
    
    for (var i = 0; i < size; i++)
    {
        var element = ds_list_find_value(zoneGridList, i);
        
        if (element[0] == arg0)
            return element[1];
    }
    
    __show_debug_message("Zone not found: " + arg0);
    return undefined;
};

ReverseList = function(arg0)
{
    var templist = __dsDebuggerListCreate();
    var i = ds_list_size(arg0) - 1;
    
    while (i >= 0)
    {
        ds_list_add(templist, ds_list_find_value(arg0, i));
        i--;
    }
    
    ds_list_copy(arg0, templist);
    templist = __dsDebuggerListDestroy(templist);
};

RoomRestart = function()
{
    global.FailCount++;
    global.FailTime += ((current_time - startTime) / 1000);
    __show_debug_message("Fail generation " + string(global.FailCount));
    var _array = global.GlMapAnalytic.FailSeed;
    array_set(_array, array_length(_array), global.seed);
    scr_glmap_destroyGrid();
    scr_globalmapBatchDestroy();
    global.saveDataMap = __dsDebuggerMapDestroy(global.saveDataMap);
    scr_saveDataMapInit();
    room_restart();
};

RemoveZone = function(arg0, arg1, arg2)
{
    GetFreeZone = function(arg0, arg1, arg2)
    {
        for (var i = 0; i < array_length(arg0); i++)
        {
            var zone = arg0[i];
            
            if (arg1 >= zone.rangeX.Min && arg1 <= zone.rangeX.Max && arg2 >= zone.rangeY.Min && arg2 <= zone.rangeY.Max)
                return zone;
        }
        
        return arg0[0];
    };
    
    var zone = GetFreeZone(arg0, arg1, arg2);
    array_delete(arg0, zone.number, 1);
};

function randomForestSeed()
{
    var range = argument[0];
    var num = 0;
    
    switch (argument_count)
    {
        case 2:
            num = argument[1];
            break;
        
        case 3:
            num = argument[1] + (argument[2] * 65536);
            break;
    }
    
    var seed = global.seed + num;
    random_set_seed(seed);
    rand = irandom_range(0, range);
    return round(rand);
}

function initialiseForestMap()
{
    var map = __dsDebuggerGridCreate(width, height);
    
    for (var i = 0; i < width; i++)
    {
        for (var j = 0; j < height; j++)
        {
            if (random(1) < (chanceToStartAlive + ds_grid_get(spawnChance, i, j)))
                ds_grid_set(map, i, j, true);
        }
    }
    
    return map;
}

function countForestAliveNeighbours(arg0, arg1, arg2)
{
    var count = 0;
    var gridWidth = ds_grid_width(arg0);
    var gridHeight = ds_grid_height(arg0);
    
    for (var i = -1; i < 2; i++)
    {
        for (var j = -1; j < 2; j++)
        {
            var neighbour_x = arg1 + i;
            var neighbour_y = arg2 + j;
            
            if (i == 0 && j == 0)
                continue;
            
            if (neighbour_x < 0 || neighbour_y < 0 || neighbour_x >= gridWidth || neighbour_y >= gridHeight)
                count = count + 1;
            else if (ds_grid_get(arg0, neighbour_x, neighbour_y))
                count = count + 1;
        }
    }
    
    return count;
}

function doForestSimulationStep(arg0)
{
    var newMap = __dsDebuggerGridCreate(width, height);
    
    for (var _x = 0; _x < ds_grid_width(arg0); _x++)
    {
        for (var _y = 0; _y < ds_grid_height(arg0); _y++)
        {
            var nbs = countForestAliveNeighbours(arg0, _x, _y);
            
            if (ds_grid_get(arg0, _x, _y))
            {
                if (nbs < deathLimit)
                    ds_grid_set(newMap, _x, _y, false);
                else
                    ds_grid_set(newMap, _x, _y, true);
            }
            else if (nbs > birthLimit)
            {
                ds_grid_set(newMap, _x, _y, true);
            }
            else
            {
                ds_grid_set(newMap, _x, _y, false);
            }
        }
    }
    
    arg0 = __dsDebuggerGridDestroy(arg0);
    return newMap;
}

function generateForestMap()
{
    var map = initialiseForestMap();
    
    for (var i = 0; i < numberOfSteps; i++)
        map = doForestSimulationStep(map);
    
    return map;
}

GetForestSpriteIndex = function(arg0, arg1, arg2)
{
    var _spriteShadowIndex = -4;
    var _spriteIndex;
    
    switch (arg0)
    {
        case "Pine":
        case "Tundra":
            _spriteIndex = 8409;
            _spriteShadowIndex = 8410;
            
            if (arg1)
            {
                _spriteIndex = 13541;
                _spriteShadowIndex = 6939;
            }
            
            if (arg2)
            {
                _spriteIndex = 210;
                _spriteShadowIndex = 6247;
            }
            
            break;
        
        case "HalfSnow":
            _spriteIndex = 8415;
            _spriteShadowIndex = 8410;
            
            if (arg1)
            {
                _spriteIndex = 13541;
                _spriteShadowIndex = 6939;
            }
            
            if (arg2)
            {
                _spriteIndex = 210;
                _spriteShadowIndex = 6247;
            }
            
            break;
        
        case "Snow":
            _spriteIndex = 8414;
            _spriteShadowIndex = 8410;
            
            if (arg1)
            {
                _spriteIndex = 13541;
                _spriteShadowIndex = 6939;
            }
            
            if (arg2)
            {
                _spriteIndex = 210;
                _spriteShadowIndex = 6247;
            }
            
            break;
        
        case "Middle":
        default:
            _spriteIndex = 8402;
            _spriteShadowIndex = 8406;
            
            if (arg1)
            {
                _spriteIndex = 12013;
                _spriteShadowIndex = 13047;
            }
            
            if (arg2)
            {
                _spriteIndex = 5050;
                _spriteShadowIndex = 869;
            }
            
            break;
    }
    
    return [_spriteIndex, _spriteShadowIndex];
};

CanSetForest = function(arg0, arg1)
{
    var globalTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var biome = ds_map_find_value(globalTile, "Biome");
    var forestDungeon = true;
    
    if (ds_map_find_value(globalTile, "Type") == "Dungeon" && ds_map_find_value(globalTile, "Subtype") != "Cave")
        forestDungeon = false;
    
    if (biome != "Steppe" && biome != "Mount" && ds_map_find_value(globalTile, "Type") != "Settlement" && ds_map_find_value(globalTile, "Subtype") != "Location" && forestDungeon == true && array_get(ds_map_find_value(globalTile, "Water"), UnknownEnum.Value_0) != "Sea" && array_get(ds_map_find_value(globalTile, "Water"), UnknownEnum.Value_0) != "Lake")
        return true;
    else
        return false;
};

SetWeightOffset = function(arg0, arg1)
{
    ds_grid_set(forestGrid, arg0, arg1, -2);
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            if (i == 0 && j == 0)
                continue;
            
            var newX = arg0 + i;
            var newY = arg1 + j;
            newX = clamp(newX, 0, global.worldWidth - 1);
            newY = clamp(newY, 0, global.worldHeight - 1);
            
            if (ds_grid_get(forestGrid, newX, newY) == 0)
                ds_grid_set(forestGrid, newX, newY, -1);
        }
    }
};

CountAliveNeighbours = function(arg0, arg1, arg2)
{
    var count = 0;
    var gridWidth = ds_grid_width(arg0);
    var gridHeight = ds_grid_height(arg0);
    
    for (var i = -1; i < 2; i++)
    {
        for (var j = -1; j < 2; j++)
        {
            var neighbour_x = arg1 + i;
            var neighbour_y = arg2 + j;
            
            if (i == 0 && j == 0)
                continue;
            
            if (neighbour_x < 0 || neighbour_y < 0 || neighbour_x >= gridWidth || neighbour_y >= gridHeight || ds_grid_get(arg0, neighbour_x, neighbour_y))
                count++;
        }
    }
    
    return count;
};

DoSimulationStep = function(arg0)
{
    for (var _x = 0; _x < ds_grid_width(arg0); _x++)
    {
        for (var _y = 0; _y < ds_grid_height(arg0); _y++)
        {
            var nbs = CountAliveNeighbours(arg0, _x, _y);
            
            if (ds_grid_get(arg0, _x, _y))
            {
                if (nbs < deathLimit)
                    ds_grid_set(arg0, _x, _y, false);
                else
                    ds_grid_set(arg0, _x, _y, true);
            }
            else if (nbs > birthLimit)
            {
                ds_grid_set(arg0, _x, _y, true);
            }
            else
            {
                ds_grid_set(arg0, _x, _y, false);
            }
        }
    }
};

BuildForestWeight = function(arg0, arg1, arg2)
{
    var tileWeight = 0;
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            var newX = arg1 + i;
            var newY = arg2 + j;
            
            if ((i == 0 && j == 0) || newX < 0 || newX >= global.worldWidth || newY < 0 || newY >= global.worldHeight)
                continue;
            
            if (ds_grid_get(arg0, newX, newY))
                tileWeight += 1;
            else
                tileWeight -= 2;
        }
    }
    
    if (tileWeight >= 3)
        tileWeight = UnknownEnum.Value_3;
    
    if (tileWeight < 3)
    {
        tileWeight = UnknownEnum.Value_1;
        
        if (isMiddleBorder)
            tileWeight = UnknownEnum.Value_2;
    }
    
    return tileWeight;
};

getUnicArrayElement = function(arg0, arg1)
{
    for (var i = 0; i < array_length(arg0); i++)
    {
        var arrayElement = arg0[i];
        
        if (arrayElement == arg1)
        {
            array_delete(arg0, i, 1);
            break;
        }
    }
    
    var size = array_length(arg0) - 1;
    return arg0[irandom(size)];
};

DrawRoad = function(arg0, arg1)
{
    arg0 = clamp(arg0, 0, global.worldWidth - 1);
    arg1 = clamp(arg1, 0, global.worldHeight - 1);
    var imageIndex = scr_glmap_findRoadTile(arg0, arg1);
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var biome = ds_map_find_value(glTile, "Biome");
    var roadSprite = 8363;
    
    switch (biome)
    {
        case "Steppe":
            roadSprite = 8364;
            break;
    }
    
    array_set(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_0, "Road");
    scr_glmap_addSprite(arg0 * 52, arg1 * 52, roadSprite, UnknownEnum.Value_5, imageIndex);
};

HasRoadEncounter = function(arg0, arg1)
{
    for (var _xx = -2; _xx <= 2; _xx++)
    {
        for (var _yy = -2; _yy <= 2; _yy++)
        {
            var newX = arg0 + _xx;
            var newY = arg1 + _yy;
            newX = clamp(newX, 0, global.worldWidth - 1);
            newY = clamp(newY, 0, global.worldHeight - 1);
            var glTile = ds_grid_get(global.terrainGrid, newX, newY);
            
            if (ds_map_find_value(glTile, "Class") == "RoadAltar" || ds_map_find_value(glTile, "Class") == "RoadCart")
                return true;
        }
    }
    
    return false;
};

CreateCollisionRoadTemplate = function()
{
    BypassTheMap(function(arg0, arg1)
    {
        if (array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Water"), UnknownEnum.Value_0) == "Sea" || array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Water"), UnknownEnum.Value_0) == "Lake")
            astar_add_cell(global.roadCollisionGrid, arg0, arg1);
        
        if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Type") != "Wild")
            astar_add_cell(global.roadCollisionGrid, arg0, arg1);
        
        var index = scr_glmap_findRiverTile(arg0, arg1);
        
        switch (index)
        {
            case 0:
                if (!scr_glmap_findRiverTile(arg0, arg1 - 1) && !scr_glmap_findRiverTile(arg0, arg1 + 1) && astar_get_weight(global.roadCollisionGrid, arg0, arg1 - 1) != 1000000 && astar_get_weight(global.roadCollisionGrid, arg0, arg1 + 1) != 1000000)
                {
                    astar_add_cell(global.roadCollisionGrid, arg0, arg1, 1);
                    astar_add_cell(global.roadCollisionGrid, arg0 + 1, arg1);
                    astar_add_cell(global.roadCollisionGrid, arg0 - 1, arg1);
                }
                
                break;
            
            case 1:
                if (!scr_glmap_findRiverTile(arg0 - 1, arg1) && !scr_glmap_findRiverTile(arg0 + 1, arg1) && astar_get_weight(global.roadCollisionGrid, arg0 - 1, arg1) != 1000000 && astar_get_weight(global.roadCollisionGrid, arg0 + 1, arg1) != 1000000)
                {
                    astar_add_cell(global.roadCollisionGrid, arg0, arg1, 1);
                    astar_add_cell(global.roadCollisionGrid, arg0, arg1 + 1);
                    astar_add_cell(global.roadCollisionGrid, arg0, arg1 - 1);
                }
                
                break;
            
            case -1:
                break;
            
            default:
                astar_add_cell(global.roadCollisionGrid, arg0, arg1);
        }
        
        if (ds_grid_get(roadCollision, arg0, arg1) == 1)
            astar_add_cell(global.roadCollisionGrid, arg0, arg1);
        else if (ds_grid_get(roadCollision, arg0, arg1) == 2)
            astar_add_cell(global.roadCollisionGrid, arg0, arg1, 1);
    });
};

BuildRoad = function(arg0, arg1, arg2, arg3, arg4 = -4, arg5 = false, arg6 = false)
{
    arg0 = clamp(arg0, 0, global.worldWidth - 1);
    arg1 = clamp(arg1, 0, global.worldHeight - 1);
    arg2 = clamp(arg2, 0, global.worldWidth - 1);
    arg3 = clamp(arg3, 0, global.worldHeight - 1);
    astar_add_cell(global.roadCollisionGrid, arg0, arg1, 1);
    astar_add_cell(global.roadCollisionGrid, arg2, arg3, 1);
    var _path = path_add();
    astar_grid_path(global.roadCollisionGrid, _path, arg0, arg1, arg2, arg3, arg5);
    var nextY = 0;
    var isFalsePath = false;
    var _end = false;
    var isField = true;
    var pathNumber = path_get_number(_path);
    
    for (var i = 0; i <= pathNumber; i++)
    {
        var _xx = path_get_point_x(_path, i);
        var _yy = path_get_point_y(_path, i);
        
        if (!scr_glmap_hasRoad(_xx, _yy) || arg6)
        {
            array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _xx, _yy), "Road"), UnknownEnum.Value_0, "Road");
            
            if (arg4 != -4)
                astar_add_cell(global.roadCollisionGrid, _xx, _yy, arg4);
            
            isField = false;
        }
        else if (!isField)
        {
            pathNumber = i;
            break;
        }
    }
    
    for (var i = 0; i <= pathNumber; i++)
    {
        var _xx = path_get_point_x(_path, i);
        var _yy = path_get_point_y(_path, i);
        var nextX = _xx;
        nextY = _yy;
        
        if (_xx == 0 || _yy == 0 || _xx >= global.worldWidth || _yy >= global.worldHeight)
            _end = true;
        
        if (i > 0)
        {
            var randomDirection = irandom(1);
            var _direction = 
            {
                x: nextX - lastX,
                y: nextY - lastY
            };
            
            if ((abs(_direction.x) + abs(_direction.y)) == 2)
            {
                var localDirection = irandom(1);
                var roadX, roadY;
                
                if (localDirection == 0)
                {
                    roadX = lastX;
                    roadY = nextY;
                }
                else
                {
                    roadX = nextX;
                    roadY = lastY;
                }
                
                if (scr_glmap_hasRoad(roadX - nextX, roadY - nextY) || scr_glmap_hasRoad(roadX - lastX, roadY - lastY))
                {
                    if (localDirection == 1)
                    {
                        localDirection = 0;
                        roadX = lastX;
                        roadY = nextY;
                    }
                    else
                    {
                        localDirection = 1;
                        roadX = nextX;
                        roadY = lastY;
                    }
                }
                
                array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, roadX, roadY), "Road"), UnknownEnum.Value_0, "Road");
                
                if (arg4 != -4)
                    astar_add_cell(global.roadCollisionGrid, roadX, roadY, arg4);
                
                if (roadY == nextY)
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, max(roadX, nextX), roadY), "Road"), UnknownEnum.Value_2, true);
                else
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, roadX, max(roadY, nextY)), "Road"), UnknownEnum.Value_1, true);
                
                if (roadY == lastY)
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, max(lastX, roadX), lastY), "Road"), UnknownEnum.Value_2, true);
                else
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, lastX, max(lastY, roadY)), "Road"), UnknownEnum.Value_1, true);
            }
            
            if (_direction.x == 0 && _direction.y == 1)
                array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _xx, _yy), "Road"), UnknownEnum.Value_1, true);
            
            if (_direction.x == 0 && _direction.y == -1)
                array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _xx, _yy + 1), "Road"), UnknownEnum.Value_1, true);
            
            if (_direction.x == 1 && _direction.y == 0)
                array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _xx, _yy), "Road"), UnknownEnum.Value_2, true);
            
            if (_direction.x == -1 && _direction.y == 0)
                array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _xx + 1, _yy), "Road"), UnknownEnum.Value_2, true);
        }
        
        var lastX = nextX;
        var lastY = nextY;
    }
    
    path_delete(_path);
    astar_add_cell(global.roadCollisionGrid, arg0, arg1, 8);
    astar_add_cell(global.roadCollisionGrid, arg2, arg3, 8);
};

AddZonePoi = function(arg0, arg1, arg2 = -4, arg3 = 1, arg4 = global.encounterZone)
{
    var _selectZone = scr_glmap_getZone(arg4, arg0, arg1);
    _selectZone.poi += arg3;
    
    if (arg2 != -4)
        array_push(_selectZone.classes, arg2);
};

SpawnQuestPOI = function()
{
    var questLocation = ["BanditFarm", "Cart11QuestH"];
    
    for (var i = 0; i < array_length(questLocation); i++)
    {
        var startZone = 0;
        var _location = questLocation[i];
        var filter, struct;
        
        switch (_location)
        {
            case "BanditFarm":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "QuestPlaces",
                    location: "BanditFarm",
                    title: "BanditFarm",
                    _room: 247,
                    object: 2046,
                    spriteIndex: 15720,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter(-3, 0, 1, 0, 0, 0);
                break;
            
            case "FuneralCave":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "QuestPlaces",
                    location: "FuneralCave",
                    title: "FuneralCave",
                    _room: 392,
                    object: 2409,
                    spriteIndex: 15295,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                break;
            
            case "Cart11QuestH":
                struct = 
                {
                    type: "RandomEncounter",
                    subtype: "RoadEncounter",
                    class: "RoadCart",
                    location: "Cart11QuestH",
                    preset: 255
                };
                break;
            
            case "QuestSmugglerDen":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "QuestPlaces",
                    location: "QuestSmugglerDen",
                    _room: 288,
                    object: 2825,
                    spriteIndex: 12434,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Middle", 2], ["Pine", 2]], 0, 2, 1, 0, 0);
                break;
            
            case "HuntingCamp":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "QuestPlaces",
                    location: "HuntingCamp",
                    _room: 290,
                    object: 9450,
                    owner: "None"
                };
                startZone = 40;
                filter = scr_glmap_createFilter([["Steppe", -3]], 0, 1, 0, 0, 0);
                break;
            
            case "PoacherCamp":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "QuestPlaces",
                    location: "PoacherCamp",
                    _room: 291,
                    object: 9641,
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Steppe", -3]], 0, 1, 0, 0, 0);
                break;
            
            case "RelicThiefCache":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "QuestPlaces",
                    location: "RelicThiefCache",
                    _room: 289,
                    object: 3270,
                    spriteIndex: 11932,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                startZone = 40;
                filter = scr_glmap_createFilter([["Shore", -3]], 0, 1, 1, 0, 0);
                break;
        }
        
        if (_location == "BanditFarm")
        {
            var brewery = scr_glmap_getLocation("OsbrookBrewery");
            var rndCoord;
            
            do
                rndCoord = scr_glmap_getRandomPosition(brewery.x, brewery.y, irandom_range(1, 3), filter);
            until (!__is_undefined(rndCoord) && rndCoord.x >= brewery.x);
            
            var glTile = ds_grid_get(global.terrainGrid, rndCoord.x, rndCoord.y);
            var biom = ds_map_find_value(glTile, "Biome");
            var biomRoom;
            
            switch (biom)
            {
                case "Pine":
                    biomRoom = 249;
                    break;
                
                default:
                    biomRoom = 247;
                    break;
            }
            
            struct._room = biomRoom;
            scr_glmap_removeForest(rndCoord.x, rndCoord.y);
            scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, struct);
            AddZonePoi(rndCoord.x, rndCoord.y, struct.class);
        }
        else if (_location == "Cart11QuestH")
        {
            var _village = scr_glmap_getLocation("TheDrunkenWoodsmanTavern");
            var rndCoord = scr_glmap_findfreeRoad(_village.x, _village.y + 1, true);
            scr_glmap_addLocation(rndCoord.x, rndCoord.y, "RandomEncounter", "RoadEncounter", "RoadCart", "Cart11QuestH");
            scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, struct);
            AddZonePoi(rndCoord.x, rndCoord.y, struct.class);
        }
        else if (_location == "PoacherCamp")
        {
            var huntcamp = scr_glmap_getLocation("HuntingCamp");
            var rndCoord;
            
            do
                rndCoord = scr_glmap_getRandomPosition(huntcamp.x, huntcamp.y, irandom_range(1, 2), filter);
            until (!__is_undefined(rndCoord));
            
            scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, struct);
            AddZonePoi(rndCoord.x, rndCoord.y, struct.class);
        }
        else if (_location == "RelicThiefCache")
        {
            var rndCoord;
            
            do
                rndCoord = scr_glmap_getRandomPositionInArea(17, 31, 32, 36, filter);
            until (!__is_undefined(rndCoord));
            
            scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, struct);
            AddZonePoi(rndCoord.x, rndCoord.y, struct.class);
        }
        else if (_location == "FuneralCave")
        {
            ds_map_set(ds_grid_get(global.terrainGrid, 25, 9), "MountDirection", "");
            scr_glmap_addEncounter(1300, 468, struct);
            AddZonePoi(25, 9, struct.class);
        }
        else
        {
            tempZoneList = scr_glmap_createChunkArray(startZone);
            var coord = scr_glmap_zoneDistribution(tempZoneList, filter, struct.class);
            
            if (__is_undefined(coord))
            {
                __show_debug_message("SpawnQuestPOI Failed: " + string(_location));
                var _array = global.GlMapAnalytic.FailCause;
                array_set(_array, array_length(_array), string(_location));
                RoomRestart();
                return false;
            }
            
            if (variable_struct_exists(struct, "imageIndex") && ds_map_find_value(ds_grid_get(global.terrainGrid, coord.x, coord.y), "Biome") == "Pine")
                struct.imageIndex = 1;
            
            scr_glmap_addEncounter(coord.x * 52, coord.y * 52, struct);
            AddZonePoi(coord.x, coord.y, struct.class);
        }
    }
    
    return true;
};

SpawnPOI = function()
{
    var poiLocation = ["AbandonedWatermill", "WitchsHut", "HuntersCabin", "AldaCabin", "Leprosy", "AbadonedQuarry", "OrderPrison", "HermitHut", "BanditRuins", "RunicStones", "TrollTower"];
    
    for (var i = 0; i < array_length(poiLocation); i++)
    {
        var location = poiLocation[i];
        var filter, struct;
        
        switch (location)
        {
            case "RunicStones":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "Sightseeing",
                    location: "RunicStones",
                    _room: 387,
                    object: 6814,
                    spriteIndex: 7032,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Steppe", -3]], 0, 1, 1, 0, 0, 1);
                break;
            
            case "TrollTower":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "Sightseeing",
                    location: "TrollTower",
                    _room: 292,
                    object: 604,
                    spriteIndex: 9662,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Middle", -3]], 0, 2, 1, 0, 0, 1);
                break;
            
            case "HuntersCabin":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "Sightseeing",
                    location: "HuntersCabin",
                    _room: 385,
                    object: 203,
                    spriteIndex: 11821,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Middle", 2]], 0, 1, 1, 0, 0);
                break;
            
            case "AldaCabin":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "Sightseeing",
                    location: "AldaCabin",
                    _room: 737,
                    object: 1716,
                    spriteIndex: 4787,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Middle", 2]], 0, 1, 1, 0, 0);
                break;
            
            case "WitchsHut":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "Sightseeing",
                    location: "WitchsHut",
                    _room: 73,
                    object: 1591,
                    spriteIndex: 13746,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Middle", 2], ["Pine", 2]], 0, 1, 1, 0, 0);
                break;
            
            case "Leprosy":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "Sightseeing",
                    location: "Leprosy",
                    _room: 510,
                    object: 49,
                    spriteIndex: 14204,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Middle", 2], ["Pine", 2]], 0, 1, 1, 0, 0);
                break;
            
            case "AbadonedQuarry":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "Sightseeing",
                    location: "AbadonedQuarry",
                    _room: 204,
                    object: 1079,
                    spriteIndex: 13683,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Steppe", -3]], 0, 1, 1, 0, 0, 1);
                break;
            
            case "OrderPrison":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "Sightseeing",
                    location: "OrderPrison",
                    _room: 388,
                    object: 2321,
                    spriteIndex: 10853,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Steppe", -3]], 0, 1, 1, 0, 0, 1);
                break;
            
            case "HermitHut":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "Sightseeing",
                    location: "HermitHut",
                    _room: 77,
                    object: 3472,
                    spriteIndex: 15304,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Middle", -3], ["Pine", -3]], 0, 1, 1, 0, 0);
                break;
            
            case "BanditRuins":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "Sightseeing",
                    location: "BanditRuins",
                    _room: 81,
                    object: 2257,
                    spriteIndex: 8373,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Middle", 2], ["Pine", 2]], 0, 1, 1, 0, 0);
                break;
            
            case "AbandonedWatermill":
                struct = 
                {
                    type: "PointOfInterest",
                    subtype: "Location",
                    class: "Sightseeing",
                    location: "AbandonedWatermill",
                    _room: 383,
                    object: 2940,
                    spriteIndex: 5595,
                    imageIndex: 0,
                    roadConnector: [false, false, false, false],
                    owner: "None"
                };
                filter = scr_glmap_createFilter([["Middle", -3], ["Pine", -3]], 0, 1, 1, -12, 0);
                break;
        }
        
        var coord = undefined;
        
        switch (location)
        {
            case "HermitHut":
                coord = scr_glmap_getCoordinateInZone(GetZone("HermitHut"), filter);
                break;
            
            case "RunicStones":
                coord = scr_glmap_getCoordinateInZone(GetZone("RunicStones"), filter);
                break;
            
            case "HuntersCabin":
                coord = scr_glmap_getCoordinateInZone(GetZone("HuntersCabin"), filter);
                break;
            
            case "AldaCabin":
                coord = scr_glmap_getCoordinateInZone(GetZone("AldaCabin"), filter);
                break;
            
            case "TrollTower":
                coord = scr_glmap_getCoordinateInZone(GetZone("TrollTower"), filter);
                break;
            
            case "OrderPrison":
                coord = scr_glmap_getCoordinateInZone(GetZone("OrderPrison"), filter);
                break;
            
            case "AbadonedQuarry":
                coord = scr_glmap_getCoordinateInZone(GetZone("AbadonedQuarry"), filter);
                break;
            
            default:
                coord = scr_glmap_zoneDistribution(tempZoneList, filter, struct.class);
        }
        
        if (__is_undefined(coord))
        {
            __show_debug_message("SpawnPOI Failed: " + string(location));
            var _array = global.GlMapAnalytic.FailCause;
            array_set(_array, array_length(_array), string(location));
            RoomRestart();
            return false;
        }
        
        if (ds_map_find_value(ds_grid_get(global.terrainGrid, coord.x, coord.y), "Biome") == "Pine")
        {
            if (variable_struct_exists(struct, "imageIndex"))
                struct.imageIndex = 1;
            
            if (location == "HermitHut")
                struct._room = 416;
            
            if (location == "Leprosy")
                struct._room = 78;
            
            if (location == "WitchsHut")
                struct._room = 515;
        }
        
        scr_glmap_addEncounter(coord.x * 52, coord.y * 52, struct);
        AddZonePoi(coord.x, coord.y, struct.class);
    }
    
    return true;
};

SpawnFerralDungeon = function()
{
    var dungeonsArray = [ferralCatacomb, ferralCrypt, ferralCryptSteppe, ferralBastion, ferralCave, ferralCaveSteppe];
    var dungeonsArrayLength = array_length(dungeonsArray);
    
    for (var _d = 0; _d < dungeonsArrayLength; _d++)
    {
        var _array = dungeonsArray[_d];
        var _count = array_length(_array);
        var dungeonLocation;
        
        switch (_array)
        {
            case ferralCatacomb:
                dungeonLocation = "Catacombs";
                break;
            
            case ferralCrypt:
                dungeonLocation = "Crypt";
                break;
            
            case ferralCryptSteppe:
                dungeonLocation = "Crypt_steppe";
                break;
            
            case ferralBastion:
                dungeonLocation = "Bastion";
                break;
            
            case ferralCave:
                dungeonLocation = "Cave";
                break;
            
            case ferralCaveSteppe:
                dungeonLocation = "Cave_steppe";
                break;
        }
        
        for (var i = 0; i < _count; i++)
        {
            var _dungeonType = dungeonLocation;
            var filter, dungeonStruct;
            
            switch (_dungeonType)
            {
                case "Catacombs":
                    dungeonStruct = ds_unique_object_get("ferralCatacomb", false);
                    filter = scr_glmap_createFilter([["Middle", -3], ["Pine", -3]], 80, 2, 2, 1, 1, 2, -3, "map_osbrook");
                    break;
                
                case "Bastion":
                    dungeonStruct = ds_unique_object_get("ferralBastion", false);
                    filter = scr_glmap_createFilter([["Middle", -3], ["Pine", -3]], 80, 2, 2, 1, 1, 2, -3, "map_osbrook");
                    
                    if (dungeonStruct == Bastion05)
                        filter = scr_glmap_createFilter([["Steppe", -3]], 80, 2, 2, 1, 1, 2, -3, "map_osbrook");
                    
                    break;
                
                case "Crypt":
                    filter = scr_glmap_createFilter([["Middle", 1], ["Pine", 1]], 80, 2, 2, 1, 1, 2, -3, "map_osbrook");
                    dungeonStruct = ds_unique_object_get("ferralCrypt", false);
                    break;
                
                case "Cave":
                    filter = scr_glmap_createFilter([["Middle", 1], ["Pine", 1]], 0, 1, 0, 0, 0, 0);
                    dungeonStruct = ds_unique_object_get("ferralCave", false);
                    break;
                
                case "Cave_steppe":
                    filter = scr_glmap_createFilter([["Steppe", -3]], 0, 1, 0, 0, 0, 0);
                    dungeonStruct = ds_unique_object_get("ferralCaveSteppe", false);
                    break;
                
                case "Crypt_steppe":
                    filter = scr_glmap_createFilter([["Steppe", -3]], 80, 2, 2, 1, 1, 2, -3, "map_osbrook");
                    dungeonStruct = ds_unique_object_get("ferralCryptSteppe", false);
                    break;
            }
            
            var coord = scr_glmap_zoneDistribution(feralDungeonZoneList, filter, _dungeonType);
            
            if (__is_undefined(coord))
            {
                __show_debug_message("SpawnFerralDungeon Failed: " + string(_dungeonType));
                _array = global.GlMapAnalytic.FailCause;
                array_set(_array, array_length(_array), string(_dungeonType));
                RoomRestart();
                return false;
            }
            
            var glBiome = ds_map_find_value(ds_grid_get(global.terrainGrid, coord.x, coord.y), "Biome");
            var dungeonBiom;
            
            switch (glBiome)
            {
                case "Steppe":
                    dungeonBiom = UnknownEnum.Value_2;
                    break;
                
                case "Pine":
                    dungeonBiom = UnknownEnum.Value_1;
                    break;
                
                case "Middle":
                    dungeonBiom = UnknownEnum.Value_0;
                    break;
            }
            
            dungeonStruct[dungeonBiom].mobTier = new Range(10, 20);
            dungeonStruct[dungeonBiom].remoteDungeon = true;
            scr_glmap_addEncounter(coord.x * 52, coord.y * 52, dungeonStruct[dungeonBiom]);
            AddZonePoi(coord.x, coord.y, _dungeonType);
        }
    }
    
    return true;
};

SpawnEnemyCamp = function(arg0)
{
    var campArrayLen = array_length(arg0);
    var campCreated = array_create(campArrayLen, 0);
    var cycleCount = 0;
    var countMax = 0;
    
    for (var i = 0; i < campArrayLen; i++)
    {
        var startZone = 0;
        var _class = arg0[i][UnknownEnum.Value_0];
        var _location = _class;
        var multiFilter = false;
        var campNumber = arg0[i][UnknownEnum.Value_1];
        
        if (campNumber > countMax)
            countMax = campNumber;
        
        if (campNumber == 0)
        {
            if (i == (array_length(arg0) - 1))
            {
                if (countMax == 0)
                    break;
                else
                    countMax = 0;
                
                cycleCount++;
                i = -1;
            }
        }
        else
        {
            var obj, filter;
            
            switch (_class)
            {
                case "CrawlerBanditcamp":
                    filter = scr_glmap_createFilter([["Middle", -3]]);
                    _location = "Camp";
                    obj = 7857;
                    break;
                
                case "HiveBanditcamp":
                    filter = scr_glmap_createFilter([["Middle", -3]]);
                    _location = "Camp";
                    obj = 8548;
                    break;
                
                case "RiverBanditcamp":
                    multiFilter = true;
                    filter = [scr_glmap_createFilter([["Middle", -3]], 0, 1, 0, -12, 0), scr_glmap_createFilter([["Middle", -3]], 0, 1, 0, -14, 0), scr_glmap_createFilter([["Middle", -3]], 0, 1, 0, -13, 0)];
                    _location = "Camp";
                    obj = 692;
                    break;
                
                case "RiverBanditcampSteppe":
                    filter = scr_glmap_createFilter([["Steppe", -3]], 0, 1, 0, -12, 0);
                    _location = "Camp";
                    obj = 877;
                    break;
                
                case "CommonBanditcamp":
                    filter = scr_glmap_createFilter(-3);
                    obj = 589;
                    break;
                
                case "HornetHive":
                    filter = scr_glmap_createFilter([["Middle", 1], ["Pine", 1]], 50);
                    obj = 3238;
                    break;
                
                case "GhoulDen":
                    filter = scr_glmap_createFilter([["Middle", 1], ["Pine", 1]], 50);
                    obj = 1449;
                    break;
                
                case "DeerHuntingGrounds":
                    filter = scr_glmap_createFilter([["Middle", 1], ["Pine", -3], ["Snow", -3]], 50);
                    obj = 348;
                    break;
                
                case "BearHuntingGrounds":
                    filter = scr_glmap_createFilter([["Middle", 1], ["Pine", 1], ["Snow", 1]], 50);
                    obj = 1145;
                    break;
                
                case "BisonHuntingGrounds":
                    filter = scr_glmap_createFilter([["Steppe", -3]], 50);
                    startZone = 40;
                    obj = 1030;
                    break;
                
                case "HarpyNest":
                    filter = scr_glmap_createFilter([["Steppe", -3]], 50);
                    obj = 6258;
                    startZone = 40;
                    break;
                
                case "GulonDen":
                    filter = scr_glmap_createFilter([["Steppe", -3]], 50);
                    obj = 1125;
                    startZone = 40;
                    break;
                
                case "TrollDen":
                    filter = scr_glmap_createFilter([["Middle", 1], ["Pine", 1], ["Snow", 1]], 50);
                    obj = 3302;
                    break;
                
                case "BoarHuntingGrounds":
                    filter = scr_glmap_createFilter([["Middle", 1], ["Pine", -3], ["Snow", -3]], 50);
                    obj = 581;
                    break;
                
                case "MooseHuntingGrounds":
                    filter = scr_glmap_createFilter([["Middle", 1], ["Pine", 1], ["Snow", 1]], 50);
                    obj = 9577;
                    break;
                
                case "SaigaHuntingGrounds":
                    filter = scr_glmap_createFilter([["Steppe", -3]], 50);
                    startZone = 40;
                    obj = 8608;
                    break;
                
                case "WolfHuntingGrounds":
                    filter = scr_glmap_createFilter([["Middle", 1], ["Pine", -3], ["Snow", -3]], 50);
                    obj = 2824;
                    break;
                
                case "CrawlerBurrow":
                    filter = scr_glmap_createFilter([["Middle", -3], ["Pine", -3]], 50);
                    obj = 2727;
                    break;
            }
            
            tempZoneList = scr_glmap_createChunkArray(startZone);
            var struct = 
            {
                type: "PointOfInterest",
                class: _class,
                location: _location,
                object: obj,
                owner: "None"
            };
            var coord = undefined;
            
            if (!multiFilter)
            {
                coord = scr_glmap_zoneDistribution(tempZoneList, filter, struct.class);
            }
            else
            {
                var _filter = filter[cycleCount];
                coord = scr_glmap_zoneDistribution(tempZoneList, _filter, struct.class);
            }
            
            arg0[i][UnknownEnum.Value_1] = arg0[i][UnknownEnum.Value_1] - 1;
            
            if (__is_undefined(coord))
            {
                if (!multiFilter)
                    arg0[i][UnknownEnum.Value_1] = 0;
            }
            else
            {
                scr_glmap_addEncounter(coord.x * 52, coord.y * 52, struct);
                scr_glmap_setWildernessArea(coord.x, coord.y, 1, 30);
                AddZonePoi(coord.x, coord.y, struct.class);
                campCreated[i]++;
            }
            
            if (i == (array_length(arg0) - 1))
            {
                if (countMax == 0)
                    break;
                else
                    countMax = 0;
                
                cycleCount++;
                i = -1;
            }
            else
            {
            }
        }
    }
    
    for (var c = 0; c < array_length(campCreated); c++)
    {
        var _class = arg0[c][UnknownEnum.Value_0];
        
        if (campCreated[c] == 0)
        {
            __show_debug_message("SpawnEnemyCamp Failed: " + string(_class));
            var _array = global.GlMapAnalytic.FailCause;
            array_set(_array, array_length(_array), string(_class));
            RoomRestart();
            return false;
        }
    }
    
    return true;
};

SpawnRoadEncounter = function()
{
    for (var _x = global.glmapStartX; _x < global.glmapEndX; _x++)
    {
        for (var _y = global.glmapStartY; _y < global.glmapEndY; _y++)
        {
            var glTile = ds_grid_get(global.terrainGrid, _x, _y);
            
            if (!scr_glmap_hasRoad(_x, _y) || ds_map_find_value(glTile, "Type") != "Wild" || scr_glmap_hasWater(_x, _y) || !scr_chance_value(35) || HasRoadEncounter(_x, _y))
                continue;
            
            var randomType = choose(1, 0, 0);
            var biome = ds_map_find_value(glTile, "Biome");
            var obj;
            
            if (bool(randomType))
            {
                var class = "RoadAltar";
                obj = 1109;
            }
            else
            {
                var class = "RoadCart";
                obj = 585;
            }
            
            instance_create_depth(_x * 52, _y * 52, 0, obj);
        }
    }
};

SpawnDungeonCamp = function()
{
    var _bastion = scr_glmap_getLocationBySubType("Bastion");
    var _crypt = scr_glmap_getLocationBySubType("Crypt");
    var _catacomb = scr_glmap_getLocationBySubType("Catacombs");
    locations = array_concat(_bastion, _crypt, _catacomb);
    var size = array_length(locations);
    
    for (var i = 0; i < size; i++)
    {
        var location = locations[i];
        var filter = scr_glmap_createFilter(-3, 0, 1, 0, 0, 0);
        var struct = 
        {
            type: "PointOfInterest",
            class: "Camp",
            object: 589,
            owner: "None"
        };
        var rndCoord = scr_glmap_getRandomPosition(location.x, location.y, 2, filter, 2, 1, 1);
        
        if (!__is_undefined(rndCoord))
        {
            scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, struct);
            AddZonePoi(rndCoord.x, rndCoord.y, struct.class);
        }
    }
};

SpawnDecorationPOI = function()
{
    var decorType = ["Pond", "HuntingTower", "Lumber", "ForestGrass", "BeeHive"];
    var locationArray = array_create(0);
    
    for (var i = 0; i < array_length(decorType); i++)
    {
        var decorArray, filter;
        
        switch (decorType[i])
        {
            case "BeeHive":
                filter = scr_glmap_createFilter([["Middle", 0], ["Pine", 0]], 0, 0, 0, 0, 0, 0, 1);
                decorArray = [["r_prce_beehive_01", 2], ["r_prce_beehive_02", 2], ["r_prce_beehive_03", 2], ["r_prce_beehive_04", 2], ["r_prce_beehive_05", 2], ["r_prce_beehive_06", 2], ["r_prce_beehive_07", 2]];
                locationArray = ["Osbrook", "Mannshire", "RottenWillow", "Denbrie", "Homestead", "NewOrchard", "KendricksHomestead", "RoadsideTower", "SouthernOutpost", "RoadsideInn", "OakenGrove"];
                break;
            
            case "Lumber":
                filter = scr_glmap_createFilter([["Middle", 1]], 0, 0, 0, 0, 0, 0, 1);
                decorArray = [["r_prce_lumber_01", 2], ["r_prce_lumber_02", 2], ["r_prce_lumber_03", 2]];
                break;
            
            case "HuntingTower":
                filter = scr_glmap_createFilter([["Middle", 1]], 0, 0, 0, 0, 0, 0, 1);
                decorArray = [["r_prce_huntingtower_01", 2]];
                break;
            
            case "Pond":
                filter = scr_glmap_createFilter([["Middle", 1]], 0, 0, 0, 0, 0, 0, 1);
                decorArray = [["r_prce_pond01", 2], ["r_prce_pond02", 2], ["r_prce_pond03", 2]];
                break;
            
            case "ForestGrass":
                filter = scr_glmap_createFilter([["Pine", 1]], 0, 0, 0, 0, 0, 0, 1);
                decorArray = [["r_prce_ForestGrass01", 2], ["r_prce_ForestGrass02", 2], ["r_prce_ForestGrass03", 2], ["r_prce_ForestGrass04", 2], ["r_prce_ForestGrass05", 2], ["r_prce_ForestGrass06", 2]];
                break;
        }
        
        var _countMax = 0;
        var _count = 0;
        
        for (var l = 0; l < array_length(decorArray); l++)
        {
            _count = decorArray[l][UnknownEnum.Value_1];
            
            if (_countMax < _count)
                _countMax = _count;
        }
        
        var _countAll = 0;
        var _fail = false;
        var _failCount = 0;
        
        repeat (_countMax)
        {
            for (var l = 0; l < array_length(decorArray); l++)
            {
                var coord = undefined;
                var _decoration = decorArray[l][UnknownEnum.Value_0];
                var _decorType = decorType[i];
                _count = decorArray[l][UnknownEnum.Value_1];
                
                if (_count > 0)
                {
                    var locationLen = array_length(locationArray);
                    
                    if (locationLen > 0)
                    {
                        var location = scr_glmap_getLocation(locationArray[0]);
                        coord = scr_glmap_getRandomPosition(location.x, location.y, 4, filter, 6, 4, 2);
                        array_delete(locationArray, 0, 1);
                    }
                    
                    if (__is_undefined(coord))
                    {
                        tempZoneList = scr_glmap_createChunkArray();
                        coord = scr_glmap_zoneDistribution(tempZoneList, filter, _decorType, true);
                    }
                    
                    decorArray[l][UnknownEnum.Value_1] = decorArray[l][UnknownEnum.Value_1] - 1;
                    
                    if (!__is_undefined(coord))
                    {
                        var glTile = ds_grid_get(global.terrainGrid, coord.x, coord.y);
                        ds_map_set(glTile, "Decoration", _decoration);
                        ds_map_set(glTile, "DecorationType", _decorType);
                        AddZonePoi(coord.x, coord.y, _decorType);
                        _countAll++;
                    }
                    else
                    {
                        _failCount++;
                        
                        if (_failCount > 0)
                        {
                            _fail = true;
                            break;
                        }
                    }
                }
                else
                {
                    continue;
                }
                
                if (_fail)
                    break;
            }
        }
    }
};

AddDungeonInZone = function(arg0, arg1, arg2)
{
    var zone = GetZone(arg0);
    var coord = scr_glmap_getCoordinateInZone(zone, arg2);
    
    if (__is_undefined(coord))
    {
        __show_debug_message("AddDungeonInZone Failed: " + string(arg0));
        var _array = global.GlMapAnalytic.FailCause;
        array_set(_array, array_length(_array), string(arg0));
        RoomRestart();
        return false;
    }
    
    var dungeonBiome;
    
    switch (ds_map_find_value(ds_grid_get(global.terrainGrid, coord.x, coord.y), "Biome"))
    {
        case "Steppe":
            dungeonBiome = UnknownEnum.Value_2;
            break;
        
        case "Pine":
            dungeonBiome = UnknownEnum.Value_1;
            break;
        
        case "Middle":
            dungeonBiome = UnknownEnum.Value_0;
            break;
    }
    
    arg1[dungeonBiome].owner = arg0;
    scr_glmap_addEncounter(coord.x * 52, coord.y * 52, arg1[dungeonBiome]);
    AddZonePoi(coord.x, coord.y, arg1[dungeonBiome].class);
    return true;
};

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6
}
