event_inherited();
var _corpsesInstancesArray = scr_locationRoomEntityCorpsesInstanceGet("N/A", "N/A", roomEntityPresetTag);
var _corpsesInstancesArrayLength = array_length(_corpsesInstancesArray);

if (_corpsesInstancesArrayLength > 0)
    instance_destroy();
