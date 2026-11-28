function scr_console_build_dungeon_room(arg0)
{
    if (arg0[0] == "")
    {
        scr_console_output_list("invalid argument number", red);
        exit;
    }
    
    var _size = array_length(arg0);
    var _isOk = true;
    
    for (var i = 0; i < _size; i += 2)
    {
        var _roomName = arg0[i];
        var _room = __asset_get_index(_roomName);
        
        if (_room == -1)
        {
            _isOk = false;
            break;
        }
    }
    
    if (_isOk && !instance_exists(o_dungeonTestController))
    {
        global.customDungeonSetting = arg0;
        scr_smoothRoomChange(188);
    }
    else
    {
        scr_console_output_list("Room not found or in process", red);
    }
}
