function scr_console_dungeon_room()
{
    var _argumentsArray = argument[0];
    
    if (_argumentsArray[0] == "" || array_length(_argumentsArray) != 1)
    {
        scr_console_output_list("invalid argument number", red);
        exit;
    }
    
    var _roomName = _argumentsArray[0];
    var _room = __asset_get_index(_roomName);
    
    if (_room == -1)
        _room = __asset_get_index("r_prc_" + _roomName);
    
    if (room_exists(_room) && !instance_exists(o_dungeonTestController))
    {
        scr_console_output_list("Teleporting in '" + string(_roomName) + "' room", green);
        global.playerGridX = -4;
        global.playerGridY = -4;
        instance_create_depth(-50, -50, 0, o_dungeonTestController, 
        {
            roomTarget: _room
        });
    }
    else
    {
        scr_console_output_list("Room not found or in process", red);
    }
}
