var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("NewOrchard");
scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "NewOrchard",
    _room: 508,
    object: 6391,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [false, true, true, false],
    owner: "Mannshire"
});
event_inherited();
