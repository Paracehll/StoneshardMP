var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("KendricksHomestead");
scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "KendricksHomestead",
    _room: 640,
    object: 2718,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [true, false, false, true],
    owner: "Denbrie"
});
event_inherited();
