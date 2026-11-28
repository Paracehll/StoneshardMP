var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getRandomPosition(_x, _y, irandom(1));
scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "PointOfInterest",
    subtype: "Location",
    class: "Sightseeing",
    location: "Abbey",
    _room: 650,
    object: 4834,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [false, false, false, true],
    owner: "None"
});
event_inherited();
