event_inherited();

if (presetName != "N/A")
{
    var _instancesList = __dsDebuggerListCreate();
    var _locationTag = scr_locationGenerateTag();
    var _roomTag = scr_locationRoomGenerateTag();
    scr_locationRoomEntityInitDataSet("static", "room", presetName);
    scr_preset_create(x + offsetX, y + offsetY, presetName, global.presets_map_encounter, _instancesList);
    scr_locationRoomEntityInitDataResetPrevious();
    scr_locationRoomStaticInstancesUpdatePresetTag(_instancesList, "static", "room", presetName);
    scr_locationRoomPresetSpawnersExecute(1332, "static", "room", presetName);
    scr_locationRoomPresetSpawnersExecute(3970, "static", "room", presetName);
    scr_locationRoomPresetLoaderCreate(_locationTag, _roomTag, presetName, -1);
    scr_locationRoomPresetSaverCreate(_locationTag, _roomTag, presetName);
    _instancesList = __dsDebuggerListDestroy(_instancesList);
}
