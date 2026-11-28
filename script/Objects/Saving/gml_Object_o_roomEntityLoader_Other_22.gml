event_inherited();
var _staticExcludedTagsArray = [];
var _dynamicExcludedTagsArray = [];

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 32768, true))
{
    array_push(_staticExcludedTagsArray, "ambush");
    array_push(_dynamicExcludedTagsArray, "ambush");
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 32768);
}

scr_locationRoomEntityStaticLoad("triggersMap", entityStaticInstancesMap, entityStaticDataMap, _staticExcludedTagsArray);
scr_locationRoomEntityDynamicLoad("triggersMap", entityDynamicDataMap, presetTag, _dynamicExcludedTagsArray);
