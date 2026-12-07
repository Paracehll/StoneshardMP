var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getCoordinateByZone("TheDrunkenWoodsmanTavern");
scr_glmap_addSatellite(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "TheDrunkenWoodsmanTavern",
    title: "TheDrunkenWoodsmanTavern",
    _room: 499,
    object: 187,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [true, false, false, true],
    owner: "Osbrook"
});
event_inherited();
