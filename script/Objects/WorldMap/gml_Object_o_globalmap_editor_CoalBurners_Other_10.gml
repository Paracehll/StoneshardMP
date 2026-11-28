var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("CoalBurners");
scr_glmap_addEncounter(_x * 52, _y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "CoalBurners",
    _room: 630,
    object: 1536,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [true, false, false, true],
    owner: "RottenWillow"
});
event_inherited();
