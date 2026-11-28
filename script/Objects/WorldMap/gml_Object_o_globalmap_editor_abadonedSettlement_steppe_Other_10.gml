var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getRandomPosition(_x, _y, irandom(2), scr_glmap_createFilter([["Steppe", -3]]));
scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "PointOfInterest",
    subtype: "Location",
    class: "Sightseeing",
    location: "PlagueVillage",
    _room: 193,
    object: 2743,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [true, false, false, true],
    owner: "None"
});
event_inherited();
