var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("Mannshire");
scr_glmap_addEncounter(x, y, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Village",
    location: "Mannshire",
    _room: 142,
    object: 1327,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [true, false, true, true],
    owner: "Mannshire"
});
event_inherited();
