function scr_dungeonGetTile(arg0, arg1)
{
    if (!instance_exists(o_dungeon_controller))
        return -4;
    
    var _room = scr_dungeonGetRoom(arg0, arg1);
    
    if (__is_undefined(_room))
        return new ctr_tileStruct("Null", arg0, arg1);
    
    var _localX = (arg0 >= _room.X) ? (arg0 - _room.X) : arg0;
    var _localY = (arg1 >= _room.Y) ? (arg1 - _room.Y) : arg1;
    var _size = array_length(_room.TilesArray);
    
    for (var i = 0; i < _size; i++)
    {
        var _tile = _room.TilesArray[i];
        
        if (_localX == _tile.X && _localY == _tile.Y)
            return _tile;
    }
    
    return new ctr_tileStruct("Null", arg0, arg1);
}
