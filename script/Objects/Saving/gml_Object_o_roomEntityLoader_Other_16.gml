event_inherited();
var _staticExcludedTagsArray = [];
var _dynamicExcludedTagsArray = [];

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 32, true))
{
    array_push(_staticExcludedTagsArray, "biome");
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 32);
}

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 16, true))
{
    array_push(_dynamicExcludedTagsArray, "drop");
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 16);
}

scr_locationRoomEntityStaticLoad("lootMap", entityStaticInstancesMap, entityStaticDataMap, _staticExcludedTagsArray);
scr_locationRoomEntityDynamicLoad("lootMap", entityDynamicDataMap, presetTag, _dynamicExcludedTagsArray);
