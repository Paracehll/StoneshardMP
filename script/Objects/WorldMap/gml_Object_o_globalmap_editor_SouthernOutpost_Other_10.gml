var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("SouthernOutpost");
scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "SouthernOutpost",
    _room: 507,
    object: 2047,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [true, false, false, true],
    owner: "Mannshire"
});
event_inherited();
