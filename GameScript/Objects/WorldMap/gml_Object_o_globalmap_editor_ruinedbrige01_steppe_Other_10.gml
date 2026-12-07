var _x = x div 52;
var _y = y div 52;
scr_glmap_addEncounter(_x * 52, _y * 52, 
{
    type: "PointOfInterest",
    subtype: "Location",
    class: "Sightseeing",
    location: "ruinedbrige01Steppe",
    _room: 221,
    object: 6066,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [false, true, true, false],
    owner: "None"
});
event_inherited();
