var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("OakenGrove");
scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "OakenGrove",
    _room: 647,
    object: 9591,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [false, true, false, true],
    owner: "RottenWillow"
});
event_inherited();
