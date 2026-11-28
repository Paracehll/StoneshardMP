var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("Winery");
scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "Winery",
    _room: 143,
    object: 3478,
    spriteIndex: 8422,
    imageIndex: 0,
    roadConnector: [true, true, true, true],
    owner: "Mannshire"
});
event_inherited();
