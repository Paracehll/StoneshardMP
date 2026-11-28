event_inherited();
var _staticExcludedTagsArray = [];
var _dynamicExcludedTagsArray = [];

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 2048, true))
{
    scr_locationRoomEntityRemoveKeys(entityStaticDataMap, "room", ["is_execute", "is_lock"]);
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 2048);
}

scr_locationRoomEntityStaticLoad("doorsMap", entityStaticInstancesMap, entityStaticDataMap, _staticExcludedTagsArray);
scr_locationRoomEntityDynamicLoad("doorsMap", entityDynamicDataMap, presetTag, _dynamicExcludedTagsArray);
