var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("RoadsideTower");
scr_glmap_addSatellite(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "RoadsideTower",
    title: "RoadsideTower",
    _room: 502,
    object: 1070,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [true, false, false, true],
    owner: "Osbrook"
});
event_inherited();
