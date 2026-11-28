function scr_dungeonSpawnDebris(arg0)
{
    var _roomArray = array_create(0);
    var _size = ds_map_size(floorGraph);
    var _key = ds_map_find_first(floorGraph);
    
    for (var i = 0; i < _size; i++)
    {
        array_push(_roomArray, ds_map_find_value(floorGraph, _key));
        _key = ds_map_find_next(floorGraph, _key);
    }
    
    var _sizeRoom = array_length(_roomArray);
    var _whiteList = o_dungeon_controller.whiteListConnects;
    var _prefix = scr_dungeonGetPrefixByType(arg0.DungeonType, arg0.CurrentFloor);
    
    for (var i = 0; i < _sizeRoom; i++)
    {
        var _node = _roomArray[i];
        var _struct = ds_map_find_value(_node, "struct");
        var _connectors = _struct.ConnectorsArray;
        _size = array_length(_connectors);
        _prefix = scr_dungeonGetPrefixByType(arg0.DungeonType, arg0.CurrentFloor);
        
        for (var h = 0; h < _size; h++)
        {
            if (!_connectors[h].IsDebrice)
                continue;
            
            var _connectType = _connectors[h].Type;
            var _tech = scr_dungeonGetTech(_prefix, _connectType);
            var _tag = scr_dungeonGetTag(arg0.DungeonType, _connectType);
            var _offset = scr_dungeonGetOffset(_tag, _connectType);
            var _startCoordX = _struct.X + _connectors[h].X + _offset.x;
            var _startCoordY = _struct.Y + _connectors[h].Y + _offset.y;
            var _presetName = _tech;
            var _connectDirection = _tag;
            var _room = _struct;
            var _startX = 0;
            var _startY = 0;
            var _endX = 5;
            var _endY = 5;
            
            switch (_connectType)
            {
                case "west":
                case "east":
                    _endX = 2;
                    
                    switch (arg0.DungeonType)
                    {
                        case "Catacombs":
                        case "Bastion":
                        case "Church":
                            _endY = 4;
                            break;
                    }
                    
                    break;
                
                case "north":
                    _endX = 4;
                    _endY = 3;
                    break;
                
                case "south":
                    switch (arg0.DungeonType)
                    {
                        case "Crypt":
                            _startY = 1;
                            break;
                        
                        case "Catacombs":
                        case "Bastion":
                        case "Church":
                            _endX = 4;
                            _startY = 1;
                            break;
                    }
                    
                    _endY = 2;
                    break;
            }
            
            for (var _y = _startY; _y < _endY; _y++)
            {
                for (var _x = _startX; _x < _endX; _x++)
                {
                    var _globalX = _startCoordX + _x;
                    var _globalY = _startCoordY + _y;
                    scr_dungeonCleanUpPassage(_struct, _connectors[h], _connectType, _tag, true);
                    scr_dungeonFindDeleteTag(_struct, _connectors[h]);
                }
            }
            
            var _newX = _startCoordX * 26;
            var _newY = _startCoordY * 26;
            scr_preset_create(_newX, _newY, _presetName, global.presets_map_dungeon);
        }
    }
}
