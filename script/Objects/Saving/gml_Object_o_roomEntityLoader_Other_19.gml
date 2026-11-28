event_inherited();
var _staticExcludedTagsArray = [];
var _dynamicExcludedTagsArray = [];

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 128, true))
{
    array_push(_staticExcludedTagsArray, "biome");
    array_push(_dynamicExcludedTagsArray, "biome");
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 128);
}

scr_locationRoomEntityStaticLoad("stuffMap", entityStaticInstancesMap, entityStaticDataMap, _staticExcludedTagsArray);
scr_locationRoomEntityDynamicLoad("stuffMap", entityDynamicDataMap, presetTag, _dynamicExcludedTagsArray);
