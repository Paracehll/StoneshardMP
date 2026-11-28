event_inherited();
var glTile = ds_grid_get(global.terrainGrid, gridX, gridY);
var glBiome = ds_map_find_value(glTile, "Biome");
var glForest = ds_map_find_value(glTile, "Forest");

if (glForest > UnknownEnum.Value_0)
{
    var spriteIndex;
    
    switch (glBiome)
    {
        case "Pine":
            spriteIndex = 8409;
            break;
        
        default:
            spriteIndex = 8402;
            break;
    }
    
    var imageIndex;
    
    switch (glForest)
    {
        case UnknownEnum.Value_3:
            imageIndex = irandom_range(0, 2);
            break;
        
        case UnknownEnum.Value_2:
            imageIndex = irandom_range(3, 5);
            break;
        
        case UnknownEnum.Value_1:
            imageIndex = irandom_range(6, 8);
            break;
    }
    
    scr_glmap_addSprite(x, y, spriteIndex, UnknownEnum.Value_8, imageIndex);
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_8 = 8
}
