var _x = x div 52;
var _y = y div 52;
scr_glmap_addEncounter(_x * 52, _y * 52, 
{
    type: "Settlement",
    subtype: "HumanSettlement",
    class: "Satellite",
    location: "BridgeCamp",
    _room: 635,
    object: 1780,
    spriteIndex: sprite_index,
    imageIndex: 0,
    roadConnector: [false, true, true, false],
    owner: "Denbrie"
});
array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_0, "Road");
event_inherited();

enum UnknownEnum
{
    Value_0
}
