tileType = "PointOfInterest";
tileSubtype = "Camp";
tileClass = "CommonBanditcamp";
locationName = -4;
preset = -4;
canRepeat = true;
var biome = ds_map_find_value(ds_grid_get(global.terrainGrid, x div 52, y div 52), "Biome");

switch (biome)
{
    case "Steppe":
        arrayName = "banditcampSteppe";
        break;
    
    case "Snow":
        arrayName = "banditcampSnow";
        break;
    
    default:
        arrayName = "banditcampMid";
        break;
}

npcBoost = -4;
event_inherited();
