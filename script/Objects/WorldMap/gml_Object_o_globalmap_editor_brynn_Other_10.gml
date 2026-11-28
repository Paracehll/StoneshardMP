scr_glmap_addEncounter(x, y, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "City",
    location: "Brynn",
    _room: [172, 199, 233, 232],
    object: 1130,
    spriteIndex: sprite_index,
    imageIndex: image_index,
    roadConnector: [[true, true, true, false], [false, true, true, false], [false, false, false, false], [false, false, false, false]],
    owner: "Brynn"
}, 2, 2);
scr_glmap_addSatellite(x, y, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "BrynnSuburbs",
    title: "BrynnSuburbs",
    _room: 257,
    object: 8405,
    spriteIndex: 12442,
    imageIndex: 0,
    roadConnector: [true, false, false, true],
    owner: "Brynn"
});
event_inherited();
