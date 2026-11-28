var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("Mill");
scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "Mill",
    title: "Mill",
    _room: 115,
    object: 7392,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [false, true, true, true],
    owner: "Osbrook"
});
event_inherited();
