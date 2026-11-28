event_inherited();
var _mobsInstancesArray = scr_locationRoomEntityMobsInstanceGet("N/A", "N/A", roomEntityPresetTag);
var _mobsInstancesArrayLength = array_length(_mobsInstancesArray);

if (_mobsInstancesArrayLength == 0)
    instance_destroy();
