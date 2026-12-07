var _startGridX = camera_get_view_x(global.cameraMain) div 52;
var _endGridX = _startGridX + (camera_get_view_width(global.cameraMain) div 52) + 2;
var _startGridY = camera_get_view_y(global.cameraMain) div 52;
var _endGridY = _startGridY + (camera_get_view_height(global.cameraMain) div 52) + 2;
ZoneList = scr_glmap_createChunkArray();

if (_endGridX > global.worldWidth)
    _endGridX = global.worldWidth;

if (_endGridY >= global.worldHeight)
    _endGridY = global.worldHeight;

if (!global.globalmapDebug)
    exit;

draw_set_halign(fa_center);
var testCircleCoordinate = scr_glmap_getCirleCoordinateArray(12, 15, 6);

isCirceCoord = function(arg0, arg1, arg2)
{
    var size = array_length(arg0);
    var inCircle = false;
    
    for (var i = 0; i < size; i++)
    {
        var coord = arg0[i];
        
        if (arg1 == coord.x && arg2 == coord.y)
        {
            inCircle = true;
            break;
        }
    }
    
    return inCircle;
};

for (var _x = _startGridX; _x < _endGridX; _x++)
{
    for (var _y = _startGridY; _y < _endGridY; _y++)
    {
        _x = clamp(_x, 0, global.worldWidth - 1);
        _y = clamp(_y, 0, global.worldHeight - 1);
        var _xx = _x * 52;
        var _yy = _y * 52;
        var globalTile = ds_grid_get(global.terrainGrid, _x, _y);
        var debugLayerVal = ds_map_find_value(globalTile, drawLayer);
        draw_set_halign(fa_center);
        
        switch (drawLayer)
        {
            case "RoadCollision":
                if (mp_grid_get_cell(global.roadCollisionGrid, _x, _y) == -1)
                    draw_sprite_ext(s_map_indicator, 0, _xx, _yy, 1, 1, 0, c_red, 0.35);
                
                if (mp_grid_get_cell(global.roadCollisionGrid, _x, _y) == 0)
                    draw_sprite_ext(s_map_indicator, 0, _xx, _yy, 1, 1, 0, c_green, 0.35);
                
                break;
            
            case "zone":
                var zone = scr_glmap_getZone(ZoneList, _x, _y);
                var rangeX = zone.rangeX;
                var rangeY = zone.rangeY;
                draw_set_alpha(0.5);
                draw_set_color(zone.color);
                draw_rectangle(_xx, _yy, _xx + 52, _yy + 52, false);
                draw_set_alpha(1);
                draw_set_color(c_white);
                var poiColor = 255;
                
                if (ds_map_find_value(globalTile, "Type") != "Wild")
                {
                    if (ds_map_find_value(globalTile, "Location") == "BanditRuins" || ds_map_find_value(globalTile, "Location") == "WitchsHut" || ds_map_find_value(globalTile, "Location") == "Leprosy" || ds_map_find_value(globalTile, "Location") == "AbadonedQuarry" || ds_map_find_value(globalTile, "Location") == "HermitHut" || ds_map_find_value(globalTile, "Location") == "RelicThiefCache")
                        poiColor = 16711680;
                    
                    if (ds_map_find_value(globalTile, "Type") == "Dungeon")
                        poiColor = 8388736;
                    
                    if (ds_map_find_value(globalTile, "Type") == "RandomEncounter")
                        poiColor = 4235519;
                    
                    draw_set_alpha(0.5);
                    draw_set_color(poiColor);
                    draw_rectangle(_xx, _yy, _xx + 52, _yy + 52, false);
                    draw_set_alpha(1);
                    draw_set_color(c_white);
                }
                
                draw_set_alpha(0.3);
                draw_text(_xx + 26, _yy + 26, string(zone.number));
                draw_set_alpha(1);
                break;
            
            case "Road":
                DrawRoad(_x, _y);
                break;
            
            case "dungeonZone":
                var loc = ds_map_find_value(globalTile, "Location");
                var color = 16777215;
                
                if (loc == "Osbrook" || loc == "Mannshire" || (_x == 26 && _y == 33))
                {
                    var dungeonZone = 0;
                    
                    switch (loc)
                    {
                        case "Osbrook":
                            dungeonZone = 5;
                            color = 16711680;
                            break;
                        
                        case "Mannshire":
                            dungeonZone = 6;
                            color = 32768;
                            break;
                        
                        case "Brynn":
                            dungeonZone = 8;
                            color = 4235519;
                            break;
                    }
                    
                    draw_set_alpha(0.5);
                    draw_set_color(color);
                    var isCircle = isCirceCoord(testCircleCoordinate, _x, _y);
                    
                    if (isCircle)
                        draw_sprite_ext(s_map_indicator, 0, _xx, _yy, 1, 1, 0, c_red, 0.35);
                    
                    draw_rectangle((_x - dungeonZone) * 52, (_y - dungeonZone) * 52, ((_x + dungeonZone) * 52) + 52, ((_y + dungeonZone) * 52) + 52, false);
                    draw_set_alpha(1);
                    draw_set_color(c_white);
                }
                
                break;
            
            case "SpawnerSettings":
                if (((_x % 2) == 0 && (_y % 2) != 0) || ((_x % 2) != 0 && (_y % 2) == 0))
                    draw_sprite_ext(s_map_indicator, 0, _xx, _yy, 1, 1, 0, c_white, 0.3);
                
                draw_sprite_ext(s_map_indicator, 0, _xx, _yy, 1, 1, 0, c_red, (100 - ds_map_find_value(debugLayerVal, "Wilderness")) / 100);
                
                if (ds_map_find_value(globalTile, "Type") == "Dungeon" || ds_map_find_value(globalTile, "Type") == "Settlement")
                    draw_sprite_ext(s_map_indicator, 0, _xx, _yy, 1, 1, 0, c_blue, 0.5);
                
                draw_text_transformed(_xx + 26, _yy + 10, "Ambush: " + string(ds_map_find_value(debugLayerVal, "AmbushChance")), 0.5, 0.5, 0);
                draw_text_transformed(_xx + 26, _yy + 25, "LevelRng: " + string(ds_map_find_value(debugLayerVal, "LevelRange").Min) + "-" + string(ds_map_find_value(debugLayerVal, "LevelRange").Max), 0.5, 0.5, 0);
                draw_text_transformed(_xx + 26, _yy + 40, "Wild: " + string(ds_map_find_value(debugLayerVal, "Wilderness")), 0.5, 0.5, 0);
                break;
            
            case "Water":
                DrawWater(_x, _y);
                break;
            
            case "river":
                if (scr_glmap_findRiverTile(_x, _y) != -1)
                    draw_text_transformed(_xx + 26, _yy + 26 + 10, string(scr_glmap_findRiverTile(_x, _y)), 0.5, 0.5, 0);
                
                if (scr_glmap_findShoreTile(_x, _y) != -1)
                    draw_text_transformed(_xx + 26, _yy + 26 + 10, string(scr_glmap_findShoreTile(_x, _y)), 0.5, 0.5, 0);
                
                break;
            
            case "Type":
                draw_text_transformed(_xx + 26, _yy + 26, string(debugLayerVal), 0.5, 0.5, 0);
                
                if (ds_map_find_value(globalTile, "Type") != "Wild")
                {
                    draw_text_transformed(_xx + 26, _yy + 26 + 10, string(ds_map_find_value(globalTile, "Class")), 0.5, 0.5, 0);
                    draw_text_transformed(_xx + 26, _yy + 26 + 20, string(ds_map_find_value(globalTile, "Location")), 0.5, 0.5, 0);
                }
                
                break;
            
            case "Forest":
                if (debugLayerVal != 0)
                {
                    var opt = 0;
                    
                    switch (debugLayerVal)
                    {
                        case 3:
                            opt = 0.8;
                            break;
                        
                        case 2:
                            opt = 0.55;
                            break;
                        
                        case 1:
                            opt = 0.2;
                            break;
                    }
                    
                    draw_sprite_ext(s_map_indicator, 0, _xx, _yy, 1, 1, 0, c_green, opt);
                    draw_text_transformed(_xx + 26, _yy + 26, round(debugLayerVal), 0.5, 0.5, 0);
                }
                
                break;
            
            case "Biome":
                var color = 16777215;
                
                switch (debugLayerVal)
                {
                    case "Middle":
                        color = 32768;
                        break;
                    
                    case "Steppe":
                        color = 65535;
                        break;
                    
                    case "Pine":
                        color = 32896;
                        break;
                    
                    case "Mount":
                        color = 8421504;
                        break;
                    
                    case "Sea":
                        color = 16711680;
                        break;
                }
                
                draw_sprite_ext(s_map_indicator, 0, _xx, _yy, 1, 1, 0, color, 0.35);
                draw_text_transformed(_xx + 26, _yy + 26, string(debugLayerVal), 0.5, 0.5, 0);
                break;
            
            case "x:y":
                if (((_x % 2) == 0 && (_y % 2) != 0) || ((_x % 2) != 0 && (_y % 2) == 0))
                    draw_sprite_ext(s_map_indicator, 0, _xx, _yy, 1, 1, 0, c_white, 0.3);
                
                draw_text_transformed(_xx + 26, (_yy + 26) - 3, string(_x) + ":" + string(_y), 0.5, 0.5, 0);
                break;
            
            case "Collision":
                if (ds_map_find_value(globalTile, "Collision"))
                    draw_sprite_ext(s_map_indicator, 0, _xx, _yy, 1, 1, 0, c_blue, 0.3);
                
                break;
            
            case "OwnerCoord":
                if (is_struct(debugLayerVal))
                    draw_text_transformed(_xx + 26, (_yy + 26) - 3, string(debugLayerVal.x) + ":" + string(debugLayerVal.y), 0.5, 0.5, 0);
                
                break;
            
            case "Free place for location":
                var goodPlace = scr_glmap_isFreeTile(_x, _y, freePlaceFilter);
                
                if (_x <= 1 || _x >= (global.worldWidth - 2) || _y <= 1 || _y >= (global.worldHeight - 2))
                    goodPlace = false;
                
                if (goodPlace)
                    draw_set_color(c_green);
                else
                    draw_set_color(c_red);
                
                draw_set_alpha(0.5);
                draw_rectangle(_xx, _yy, _xx + 52, _yy + 52, false);
                draw_set_alpha(1);
                draw_set_color(c_white);
                break;
            
            case "astarCaravanGRID":
                var _grid = global.astarCaravanGrid;
                var _cellSize = 17.333333333333332;
                
                for (var _ax = 0; _ax < 3; _ax++)
                {
                    for (var _ay = 0; _ay < 3; _ay++)
                    {
                        var _cellX = _xx + (_cellSize * _ax);
                        var _cellY = _yy + (_cellSize * _ay);
                        
                        if (astar_get_weight(_grid, (_x * 3) + _ax, (_y * 3) + _ay) == 1000000)
                        {
                            draw_set_alpha(0.25);
                            draw_rectangle_color(_cellX, _cellY, _cellX + _cellSize, _cellY + _cellSize, c_red, c_red, c_red, c_red, false);
                            draw_set_alpha(1);
                        }
                        else
                        {
                            draw_text_transformed(_cellX + (_cellSize / 2), _cellY + (_cellSize / 2), astar_get_weight(_grid, (_x * 3) + _ax, (_y * 3) + _ay), 0.3, 0.3, 0);
                        }
                    }
                }
                
                break;
            
            case "astarCartGrid":
                var _grid = global.astarCartGrid;
                var _cellSize = 17.333333333333332;
                
                for (var _ax = 0; _ax < 3; _ax++)
                {
                    for (var _ay = 0; _ay < 3; _ay++)
                    {
                        var _cellX = _xx + (_cellSize * _ax);
                        var _cellY = _yy + (_cellSize * _ay);
                        
                        if (astar_get_weight(_grid, (_x * 3) + _ax, (_y * 3) + _ay) == 1000000)
                        {
                            draw_set_alpha(0.25);
                            draw_rectangle_color(_cellX, _cellY, _cellX + _cellSize, _cellY + _cellSize, c_red, c_red, c_red, c_red, false);
                            draw_set_alpha(1);
                        }
                        else
                        {
                            draw_text_transformed(_cellX + (_cellSize / 2), _cellY + (_cellSize / 2), astar_get_weight(_grid, (_x * 3) + _ax, (_y * 3) + _ay), 0.3, 0.3, 0);
                        }
                    }
                }
                
                break;
            
            case "roadCollisionGrid":
                draw_set_alpha(1);
                var _grid = global.roadCollisionGrid;
                var cellSize = 52;
                
                if (astar_get_weight(_grid, _x, _y) == 1000000)
                {
                    draw_set_alpha(0.25);
                    draw_rectangle_color(_x * cellSize, _y * cellSize, (_x * cellSize) + cellSize, (_y * cellSize) + cellSize, c_red, c_red, c_red, c_red, false);
                    draw_set_alpha(1);
                }
                else
                {
                    draw_text_transformed((_x * cellSize) + (cellSize / 2), (_y * cellSize) + (cellSize / 2), astar_get_weight(_grid, _x, _y), 0.5, 0.5, 0);
                }
                
                break;
            
            case "Filter":
                var _mouseX = mouse_x div 52;
                var _mouseY = mouse_y div 52;
                
                if (_x == _mouseX && _y == _mouseY)
                {
                    if (is_array(debugLayerVal))
                    {
                        var _len = array_length(debugLayerVal);
                        
                        if (_len > 6)
                        {
                            var biomeFilter = debugLayerVal[UnknownEnum.Value_0];
                            var minWilderness = debugLayerVal[UnknownEnum.Value_1];
                            var encountSavezone = debugLayerVal[UnknownEnum.Value_2];
                            var roadSavezone = debugLayerVal[UnknownEnum.Value_3];
                            var waterSavezone = debugLayerVal[UnknownEnum.Value_4];
                            var collisionSavezone = debugLayerVal[UnknownEnum.Value_5];
                            var biomeSaveZone = debugLayerVal[UnknownEnum.Value_6];
                            var _str = "Biome: " + string(biomeFilter) + "#" + "Wilderness: " + string(minWilderness) + "#" + "EncountSaveZone: " + string(encountSavezone) + "#" + "RoadSaveZone: " + string(roadSavezone) + "#" + "WaterSaveZone: " + string(waterSavezone) + "#" + "CollisionSaveZone: " + string(collisionSavezone) + "#" + "BiomeSaveZone: " + string(biomeSaveZone);
                            draw_text_transformed(_xx + 26, _yy + 26, string_hash_to_newline(_str), 1, 1, 0);
                        }
                    }
                    
                    var coordList = ds_map_find_value(globalTile, "ValidCoordList");
                    
                    if (is_array(coordList))
                    {
                        var _coordListLen = array_length(coordList);
                        
                        for (var i = 0; i < _coordListLen; i++)
                        {
                            var _coord = coordList[i];
                            draw_sprite_ext(s_map_indicator, 0, _coord.x * 52, _coord.y * 52, 1, 1, 0, c_green, 0.35);
                        }
                    }
                }
                
                break;
            
            case "hasShore":
                var hasShoreDirection = scr_globaltile_get("ShoreDirection", _x, _y, "none");
                var _clr = (hasShoreDirection != "none") ? 65280 : 255;
                draw_set_alpha(0.5);
                draw_rectangle_color(_xx, _yy, _xx + 52, _yy + 52, _clr, _clr, _clr, _clr, false);
                draw_set_alpha(1);
                break;
            
            case "hasDecor":
                var hasDecor = scr_glmap_hasDecor(_x, _y);
                var _clr = hasDecor ? 65280 : 255;
                draw_set_alpha(0.5);
                draw_rectangle_color(_xx, _yy, _xx + 52, _yy + 52, _clr, _clr, _clr, _clr, false);
                draw_set_alpha(1);
                break;
            
            default:
                draw_text_transformed(_xx + 26, _yy + 26, string(debugLayerVal), 0.5, 0.5, 0);
                break;
        }
    }
}

draw_set_halign(fa_left);

if (drawLayer == "zone")
{
    for (var i = 0; i < array_length(ZoneList); i++)
    {
        var _zone = ZoneList[i];
        var _scale = 0.5;
        var _y = (_zone.rangeY.Min * 52) + 10;
        var _x = (_zone.rangeX.Min * 52) + 10;
        var _clr = 16777215;
        scr_draw_text_transformed_shadow(_x, _y, "Number: " + string(_zone.number), _scale, _scale, 0, _clr);
        scr_draw_text_transformed_shadow(_x, _y + 20, "Biom: " + string(_zone.biomes), _scale, _scale, 0, _clr);
        scr_draw_text_transformed_shadow(_x, _y + 40, "X: " + string(_zone.rangeX), _scale, _scale, 0, _clr);
        scr_draw_text_transformed_shadow(_x, _y + 60, "Y: " + string(_zone.rangeY), _scale, _scale, 0, _clr);
        scr_draw_text_transformed_shadow(_x, _y + 80, "Poi: " + string(_zone.poi), _scale, _scale, 0, _clr);
        scr_draw_text_transformed_shadow(_x, _y + 100, "forest: " + string(_zone.forest), _scale, _scale, 0, _clr);
        scr_draw_text_transformed_shadow(_x, _y + 120, "river: " + string(_zone.river), _scale, _scale, 0, _clr);
        scr_draw_text_transformed_shadow(_x, _y + 140, "classes: " + string(_zone.classes), _scale, _scale, 0, _clr);
    }
}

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
