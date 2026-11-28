event_inherited();
var _staticExcludedTagsArray = [];
var _dynamicExcludedTagsArray = [];

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 256, true))
{
    array_push(_staticExcludedTagsArray, "room");
    array_push(_dynamicExcludedTagsArray, "room");
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 256);
}

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 512, true))
{
    array_push(_staticExcludedTagsArray, "biome");
    array_push(_dynamicExcludedTagsArray, "biome");
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 512);
}

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 1024, true))
{
    array_push(_staticExcludedTagsArray, "crime");
    array_push(_dynamicExcludedTagsArray, "crime");
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 1024);
}

scr_locationRoomEntityStaticLoad("containersMap", entityStaticInstancesMap, entityStaticDataMap, _staticExcludedTagsArray);
scr_locationRoomEntityDynamicLoad("containersMap", entityDynamicDataMap, presetTag, _dynamicExcludedTagsArray);
