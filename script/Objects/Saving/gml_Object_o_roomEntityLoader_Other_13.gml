event_inherited();
var _staticExcludedTagsArray = [];
var _dynamicExcludedTagsArray = [];

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 1))
{
    array_push(_staticExcludedTagsArray, "room");
    array_push(_dynamicExcludedTagsArray, "room");
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 1);
}

scr_locationRoomEntityStaticLoad("mobsMap", entityStaticInstancesMap, entityStaticDataMap, _staticExcludedTagsArray);
scr_locationRoomEntityDynamicLoad("mobsMap", entityDynamicDataMap, presetTag, _dynamicExcludedTagsArray);
