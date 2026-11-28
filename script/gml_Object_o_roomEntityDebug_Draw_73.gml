if (!global.consoleEnabled && keyboard_check_pressed(ord("O")))
{
    debugState += 2;
    
    if (debugState >= debugArrayLength)
        debugState = -2;
    
    instance_destroy(o_windowModeName);
    
    with (scr_guiCreateSimple(global.guiBaseContainerVisible, 712, -14050, 10, 10))
    {
        name = (other.debugState == -2) ? "N/A" : other.debugArray[other.debugState + 1];
        event_user(15);
        alarm[0] = room_speed;
    }
}

if (debugState == -2)
    exit;

var _script = debugArray[debugState];
var _name = debugArray[debugState + 1];
var _instancesArray = script_execute(_script);
var _instancesArrayLength = array_length(_instancesArray);

for (var _j = 0; _j < _instancesArrayLength; _j++)
{
    with (_instancesArray[_j])
        scr_drawText(x, y, object_get_name(object_index) + "\n" + roomEntityType + " | " + roomEntityTag + " | " + roomEntityPresetTag);
}
