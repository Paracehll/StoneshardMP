var _x = x div 52;
var _y = y div 52;
var rndCoord = scr_glmap_getRandomPosition(_x, _y, irandom(2));
scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, 
{
    type: "PointOfInterest",
    subtype: "Location",
    class: "QuestPlaces",
    location: "questRaidedCart",
    _room: 287,
    object: 38,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [false, true, true, false],
    owner: "None"
});
event_inherited();
