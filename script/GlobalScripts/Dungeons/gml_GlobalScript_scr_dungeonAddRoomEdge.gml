function scr_dungeonAddRoomEdge(arg0, arg1, arg2, arg3, arg4)
{
    var _aNode = ds_map_find_value(arg0, arg1);
    var _bNode = ds_map_find_value(arg0, arg3);
    ds_map_replace(_aNode, arg2, arg3);
    ds_map_replace(_aNode, "name", arg1);
    ds_map_replace(_bNode, "name", arg3);
    
    if (arg4)
    {
        var _mirrorDirection = scr_dungeonGetMirrowDirection(arg2, true);
        ds_map_replace(_bNode, _mirrorDirection, arg1);
    }
}
