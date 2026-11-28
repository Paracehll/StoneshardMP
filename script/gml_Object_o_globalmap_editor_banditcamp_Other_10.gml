var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getRandomPosition(_x, _y, irandom(2));
var biom = ds_map_find_value(ds_grid_get(global.terrainGrid, rndCoord.x, rndCoord.y), "Biome");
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

scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "PointOfInterest",
    subtype: "Location",
    class: "QuestPlaces",
    location: "BanditFarm",
    title: "BanditFarm",
    _room: biomRoom,
    object: 2046,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [false, true, true, false],
    owner: "None"
});
event_inherited();
