var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getRandomPosition(_x, _y, irandom(1));
scr_glmap_addSatellite(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Village",
    location: "OsbrookBrewery",
    _room: 224,
    object: 1007,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [false, true, true, true],
    owner: "OsbrookBrewery"
});
event_inherited();
