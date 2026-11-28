tileType = "RandomEncounter";
tileSubtype = "RoadEncounter";
tileClass = "RoadAltar";
canRepeat = false;
locationName = undefined;
preset = -4;
var biome = ds_map_find_value(ds_grid_get(global.terrainGrid, x div 52, y div 52), "Biome");

switch (biome)
{
    case "Steppe":
        arrayName = "altarSteppe";
        break;
    
    default:
        arrayName = "altarMid";
        break;
}

event_inherited();
