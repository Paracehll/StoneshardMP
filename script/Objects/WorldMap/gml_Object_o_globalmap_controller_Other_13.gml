SINGLE_TREE_NUMBER = 5;
BypassTheMap(function(arg0, arg1)
{
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var globalX = arg0 * 52;
    var globalY = arg1 * 52;
    var forestWeight = ds_map_find_value(glTile, "Forest");
    var biome = ds_map_find_value(glTile, "Biome");
    var isRoad = scr_glmap_hasRoad(arg0, arg1);
    var isWater = scr_glmap_hasWater(arg0, arg1);
    var singleTreeNumber = irandom_range(6, 9);
    var roomType = -4;
    var indexOffset = 0;
    
    if (forestWeight > UnknownEnum.Value_0)
    {
        switch (biome)
        {
            case "Pine":
            case "Tundra":
                roomType = 36;
                break;
            
            case "Snow":
                roomType = 38;
                break;
            
            default:
                roomType = 35;
                break;
        }
        
        if (ds_map_find_value(glTile, "Type") == "Wild")
        {
            if (!scr_glmap_hasWater(arg0, arg1))
                ds_map_set(glTile, "room_type", room_get_name(roomType));
        }
        else if (ds_map_find_value(glTile, "room_type") == room_get_name(r_field) || ds_map_find_value(glTile, "room_type") == room_get_name(r_pinefield))
        {
            ds_map_set(glTile, "room_type", room_get_name(roomType));
        }
        
        if (CanSetForest(arg0, arg1))
        {
            var _spriteIndexArray = GetForestSpriteIndex(biome, isRoad, isWater);
            var _spriteIndex = _spriteIndexArray[0];
            var _spriteShadowIndex = _spriteIndexArray[1];
            var _imageIndex;
            
            switch (forestWeight)
            {
                case UnknownEnum.Value_3:
                    _imageIndex = irandom_range(0, 2);
                    break;
                
                case UnknownEnum.Value_2:
                    _imageIndex = irandom_range(3, 5);
                    break;
                
                case UnknownEnum.Value_1:
                    _imageIndex = irandom_range(6, 8);
                    break;
            }
            
            if (biome == "Middle" && forestWeight == UnknownEnum.Value_3 && !isRoad && !isWater)
            {
                var localImageIndex = scr_glmap_findForestTile(arg0, arg1);
                
                if (localImageIndex != 0)
                {
                    _spriteIndex = 13471;
                    _spriteShadowIndex = 15070;
                    _imageIndex = localImageIndex;
                }
            }
            
            if (isRoad || isWater)
            {
                var localImageIndex;
                
                if (isRoad)
                    localImageIndex = scr_glmap_findRoadTile(arg0, arg1);
                
                if (isWater)
                    localImageIndex = scr_glmap_findRiverTile(arg0, arg1);
                
                _imageIndex = (localImageIndex * 3) + irandom(2);
                
                if (isRoad && isWater)
                    localImageIndex = irandom_range(42, 47);
            }
            
            scr_glmap_addSprite(globalX, globalY, _spriteShadowIndex, UnknownEnum.Value_7, _imageIndex);
            scr_glmap_addSprite(globalX, globalY, _spriteIndex, UnknownEnum.Value_7, _imageIndex);
            
            if (forestWeight < UnknownEnum.Value_3 && forestWeight > UnknownEnum.Value_0)
            {
                var _singleSpriteShadowIndex = -4;
                var _singleSpriteIndex;
                
                switch (biome)
                {
                    case "Pine":
                    case "Tundra":
                        _singleSpriteIndex = 8412;
                        _singleSpriteShadowIndex = 8413;
                        break;
                    
                    case "HalfSnow":
                        _singleSpriteIndex = 8418;
                        _singleSpriteShadowIndex = 8413;
                        break;
                    
                    case "Snow":
                        _singleSpriteIndex = 8416;
                        _singleSpriteShadowIndex = 8413;
                        break;
                    
                    case "Middle":
                    default:
                        _singleSpriteIndex = 8407;
                        _singleSpriteShadowIndex = 8408;
                        break;
                }
                
                var _topMount = false;
                
                repeat (singleTreeNumber)
                {
                    var _singleImageIndex = round(random_range(0, SINGLE_TREE_NUMBER));
                    var randomXshift = 0;
                    var randomYshift = 0;
                    
                    while (randomXshift == 0 && randomYshift == 0)
                    {
                        randomXshift = irandom_range(-1, 1);
                        randomYshift = irandom_range(-1, 1);
                    }
                    
                    if (_topMount)
                        randomYshift = -1;
                    
                    var randomX = 0;
                    var randomY = 0;
                    
                    if (randomXshift == -1)
                    {
                        if (randomYshift == -1)
                        {
                            randomX = irandom_range(13, 52);
                            randomY = irandom_range(13, 52);
                        }
                        
                        if (randomYshift == 0)
                        {
                            randomX = irandom_range(13, 52);
                            randomY = irandom_range(0, 52);
                        }
                        
                        if (randomYshift == 1)
                        {
                            randomX = irandom_range(13, 52);
                            randomY = irandom_range(0, 26);
                        }
                    }
                    
                    if (randomXshift == 0)
                    {
                        if (randomYshift == 1)
                        {
                            randomX = irandom_range(0, 52);
                            randomY = irandom_range(0, 13);
                        }
                        
                        if (randomYshift == -1)
                        {
                            randomX = irandom_range(0, 52);
                            randomY = irandom_range(13, 52);
                        }
                    }
                    
                    if (randomXshift == 1)
                    {
                        if (randomYshift == -1)
                        {
                            randomX = irandom_range(0, 13);
                            randomY = irandom_range(13, 52);
                        }
                        
                        if (randomYshift == 0)
                        {
                            randomX = irandom_range(0, 13);
                            randomY = irandom_range(0, 52);
                        }
                        
                        if (randomYshift == 1)
                        {
                            randomX = irandom_range(0, 26);
                            randomY = irandom_range(0, 13);
                        }
                    }
                    
                    var newX = arg0 + randomXshift;
                    var newY = arg1 + randomYshift;
                    var _newGlobalX = (newX * 52) + randomX;
                    var _newGlobalY = (newY * 52) + randomY;
                    newX = _newGlobalX div 52;
                    newY = _newGlobalY div 52;
                    newX = clamp(newX, 0, global.worldWidth - 1);
                    newY = clamp(newY, 0, global.worldHeight - 1);
                    var newGlobalTille = ds_grid_get(global.terrainGrid, newX, newY);
                    var _mountTop = false;
                    
                    if (newY > 0)
                    {
                        if (ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY - 1), "Biome") == "Mount")
                            _mountTop = true;
                    }
                    
                    if (!_mountTop && ds_map_find_value(newGlobalTille, "Forest") == UnknownEnum.Value_0 && CanSetForest(newX, newY) && array_get(ds_map_find_value(newGlobalTille, "Road"), UnknownEnum.Value_0) == "None" && !scr_glmap_hasForest(newX, newY) && array_get(ds_map_find_value(newGlobalTille, "Water"), UnknownEnum.Value_0) == "None")
                    {
                        scr_glmap_addSprite(_newGlobalX, _newGlobalY, _singleSpriteShadowIndex, UnknownEnum.Value_10, _singleImageIndex);
                        scr_glmap_addSprite(_newGlobalX, _newGlobalY, _singleSpriteIndex, UnknownEnum.Value_10, _singleImageIndex);
                    }
                }
            }
        }
    }
    
    if (biome != "Mount" && (biome == "Steppe" || forestWeight == 0))
    {
        if (scr_glmap_hasEncounter(arg0, arg1) || scr_glmap_hasRoad(arg0, arg1) || scr_glmap_hasWater(arg0, arg1) || ds_grid_get(customTreeWeight, arg0, arg1) > 0)
            exit;
        
        var _canSetTree = scr_chance_value(50);
        
        if (biome == "Steppe" && _canSetTree)
        {
            var randomX = irandom(52);
            var randomY = irandom(52);
            var _singleImageIndex = round(irandom_range(0, SINGLE_TREE_NUMBER));
            var _singleSpriteShadowIndex, _singleSpriteIndex;
            
            if (irandom(1))
            {
                _singleSpriteIndex = 13087;
                _singleSpriteShadowIndex = 10203;
            }
            else
            {
                _singleSpriteIndex = 14939;
                _singleSpriteShadowIndex = 16388;
            }
            
            scr_glmap_addSprite(globalX + randomX, globalY + randomY, _singleSpriteShadowIndex, UnknownEnum.Value_10, _singleImageIndex);
            scr_glmap_addSprite(globalX + randomX, globalY + randomY, _singleSpriteIndex, UnknownEnum.Value_10, _singleImageIndex);
        }
        
        if (forestWeight == 0 && scr_chance_value(7))
        {
            var randomX = irandom(52);
            var randomY = irandom(52);
            var _singleImageIndex = round(irandom_range(0, SINGLE_TREE_NUMBER));
            var _singleSpriteIndex = 14939;
            var _singleSpriteShadowIndex = 16388;
            scr_glmap_addSprite(globalX + randomX, globalY + randomY, _singleSpriteShadowIndex, UnknownEnum.Value_10, _singleImageIndex);
            scr_glmap_addSprite(globalX + randomX, globalY + randomY, _singleSpriteIndex, UnknownEnum.Value_10, _singleImageIndex);
        }
    }
});
var showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("Рисуем деревья и горы:" + string(showTime));
event_user(4);

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_7 = 7,
    Value_10 = 10
}
