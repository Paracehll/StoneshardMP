function scr_dungeonCreateRoomNode(arg0, arg1, arg2 = "None", arg3 = undefined, arg4 = undefined, arg5 = undefined, arg6 = undefined, arg7 = undefined, arg8 = -1)
{
    var _roomNode = __dsDebuggerMapCreate();
    
    if (arg8 == -1)
    {
        arg8 = global.nodeCount;
        global.nodeCount++;
    }
    
    ds_map_add(_roomNode, "north", arg4);
    ds_map_add(_roomNode, "west", arg5);
    ds_map_add(_roomNode, "east", arg6);
    ds_map_add(_roomNode, "south", arg7);
    ds_map_add(_roomNode, "struct", arg3);
    ds_map_add(_roomNode, "role", arg2);
    ds_map_add(_roomNode, "name", arg1);
    ds_map_add(_roomNode, "id", arg8);
    ds_map_add_map(arg0, arg1, _roomNode);
    return _roomNode;
}
