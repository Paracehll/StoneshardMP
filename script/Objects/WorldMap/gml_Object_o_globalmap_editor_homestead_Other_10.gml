var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getRandomPosition(_x, _y, irandom(2));
scr_glmap_addSatellite(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "Homestead",
    title: "Homestead",
    _room: 200,
    object: 2454,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [true, true, true, true],
    owner: "Brynn"
});
event_inherited();
