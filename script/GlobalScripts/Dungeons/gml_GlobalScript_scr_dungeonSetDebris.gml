function scr_dungeonSetDebris(arg0, arg1, arg2)
{
    var _sizeRoom = array_length(arg0);
    
    for (var i = 0; i < _sizeRoom; i++)
    {
        var _node = arg0[i];
        var _struct = ds_map_find_value(_node, "struct");
        var _connectors = _struct.ConnectorsArray;
        var _size = array_length(_connectors);
        
        for (var h = 0; h < _size; h++)
        {
            var _connectType = _connectors[h].Type;
            var _tag = scr_dungeonGetTag(arg1.DungeonType, _connectType);
            var _offset = scr_dungeonGetOffset(_tag, _connectType);
            var _xx = _struct.X + _connectors[h].X + _offset.x;
            var _yy = _struct.Y + _connectors[h].Y + _offset.y;
            
            if (scr_dungeonGenFreePlaceForDebris(_xx, _yy, _connectType) && scr_chance_value(arg2))
                _connectors[h].IsDebrice = true;
        }
    }
}
