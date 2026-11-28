event_inherited();
var _staticExcludedTagsArray = [];
var _dynamicExcludedTagsArray = [];

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 65536, true))
{
    array_push(_staticExcludedTagsArray, "room");
    array_push(_dynamicExcludedTagsArray, "room");
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 65536);
}

scr_locationRoomEntityStaticLoad("insectsMap", entityStaticInstancesMap, entityStaticDataMap, _staticExcludedTagsArray);
scr_locationRoomEntityDynamicLoad("insectsMap", entityDynamicDataMap, presetTag, _dynamicExcludedTagsArray);
