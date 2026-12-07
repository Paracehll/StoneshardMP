function scr_dungeonGetEnterExit(arg0)
{
    var _enter = new Vector2(0, 0);
    var _exit = new Vector2(0, 0);
    
    if (!instance_exists(o_dungeon_controller))
        return [_enter, _exit];
    
    var _floorRoomsList = o_dungeon_controller.floorRoomsList;
    var _size = ds_list_size(_floorRoomsList);
    
    for (var i = 0; i < _size; i++)
    {
        var _room = ds_list_find_value(_floorRoomsList, i);
        var _tilesArray = _room.TilesArray;
        var _arraySize = array_length(_tilesArray);
        
        for (var j = 0; j < _arraySize; j++)
        {
            var _tile = _tilesArray[j];
            
            if (_tile.Type == "Enter")
            {
                _enter.x = _tile.X + _room.X;
                _enter.y = _tile.Y + _room.Y;
            }
            
            if (_tile.Type == "Exit")
                _exit = new Vector2(_tile.X + _room.X, _tile.Y + _room.Y);
            
            if (_tile.Type == "Boss")
                _exit = new Vector2(_tile.X + _room.X, _tile.Y + _room.Y);
        }
    }
    
    return [_enter, _exit];
}
