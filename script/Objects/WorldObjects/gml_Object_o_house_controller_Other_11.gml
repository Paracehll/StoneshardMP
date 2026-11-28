var _locationTag = scr_locationGenerateTag();
var _roomTag = scr_locationRoomGenerateTag();
var _presetTag = "default";

if (scr_locationRoomPresetFlagGet(_locationTag, _roomTag, _presetTag, 1, true))
{
    var _mobsInstancesArray = scr_locationRoomEntityMobsInstanceGet("N/A", "room", _presetTag);
    var _mobsInstancesArrayLength = array_length(_mobsInstancesArray);
    
    for (var _i = 0; _i < _mobsInstancesArrayLength; _i++)
        scr_locationRoomEntityGenerateType(_mobsInstancesArray[_i], "dynamic");
    
    scr_locationRoomPresetSpawnersExecute(1332, "dynamic", "room", _presetTag);
}
else
{
    var _mobsInstancesArray = scr_locationRoomEntityMobsInstanceGet("N/A", "room", _presetTag);
    var _mobsInstancesArrayLength = array_length(_mobsInstancesArray);
    
    for (var _i = 0; _i < _mobsInstancesArrayLength; _i++)
        scr_locationRoomEntityMobsInstanceDestroy(_mobsInstancesArray[_i]);
    
    scr_locationRoomPresetSpawnersDestroy(1332, _presetTag);
}
