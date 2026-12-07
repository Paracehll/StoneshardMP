function scr_dungeonGetRoom(arg0, arg1)
{
    var _break = false;
    var _floorList = o_dungeon_controller.floorRoomsList;
    var _canvasMapSize = ds_list_size(_floorList);
    
    for (var i = 0; i < _canvasMapSize; i++)
    {
        var _room = ds_list_find_value(_floorList, i);
        var _localX = (arg0 >= _room.X) ? (arg0 - _room.X) : arg0;
        var _localY = (arg1 >= _room.Y) ? (arg1 - _room.Y) : arg1;
        var _minX = _room.X;
        var _minY = _room.Y;
        var _maxX = _room.X + _room.Width;
        var _maxY = _room.Y + _room.Height;
        
        if ((arg0 >= _minX && arg0 < _maxX) && (arg1 >= _minY && arg1 < _maxY))
        {
            var _size = array_length(_room.TilesArray);
            
            for (var h = 0; h < _size; h++)
            {
                var _tile = _room.TilesArray[h];
                
                if (_localX == _tile.X && _localY == _tile.Y && _tile.Type != "Null")
                    return _room;
            }
        }
    }
    
    return undefined;
}
