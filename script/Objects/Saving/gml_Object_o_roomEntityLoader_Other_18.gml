event_inherited();
var _staticExcludedTagsArray = [];
var _dynamicExcludedTagsArray = [];

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 4096, true))
{
    scr_locationRoomEntityRemoveKeys(entityStaticDataMap, "room", ["is_execute", "is_lock"]);
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 4096);
}

scr_locationRoomEntityStaticLoad("transitionsMap", entityStaticInstancesMap, entityStaticDataMap, _staticExcludedTagsArray);
scr_locationRoomEntityDynamicLoad("transitionsMap", entityDynamicDataMap, presetTag, _dynamicExcludedTagsArray);
