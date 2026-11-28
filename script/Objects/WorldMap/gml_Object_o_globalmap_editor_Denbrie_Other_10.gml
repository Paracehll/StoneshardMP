var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("Denbrie");
scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Village",
    location: "Denbrie",
    title: "Denbrie",
    _room: 636,
    object: 2130,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [true, false, false, false],
    owner: "Denbrie",
    dungeonDistance: []
});
event_inherited();
