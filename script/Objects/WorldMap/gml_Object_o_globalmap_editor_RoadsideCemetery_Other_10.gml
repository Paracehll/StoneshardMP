var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("RoadsideCemetery");
var struct = 
{
    type: "PointOfInterest",
    subtype: "Location",
    class: "Sightseeing",
    location: "RoadsideCemetery",
    _room: 417,
    object: 9653,
    spriteIndex: 10289,
    imageIndex: 0,
    roadConnector: [false, true, false, true],
    owner: "None"
};
var glBiome = ds_map_find_value(ds_grid_get(global.terrainGrid, rndCoord.x, rndCoord.y), "Biome");

if (glBiome == "Pine")
    struct._room = 417;

scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, struct);
event_inherited();
