event_inherited();
var _staticExcludedTagsArray = [];
var _dynamicExcludedTagsArray = [];

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 4, true))
{
    array_push(_staticExcludedTagsArray, "room");
    array_push(_dynamicExcludedTagsArray, "room");
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 4);
}

scr_locationRoomEntityStaticLoad("corpsesMap", entityStaticInstancesMap, entityStaticDataMap, _staticExcludedTagsArray);
scr_locationRoomEntityDynamicLoad("corpsesMap", entityDynamicDataMap, presetTag, _dynamicExcludedTagsArray);
