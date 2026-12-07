var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("RottenWillow");
scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Village",
    location: "RottenWillow",
    _room: 195,
    object: 7671,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [false, true, true, false],
    owner: "RottenWillow"
});
event_inherited();
