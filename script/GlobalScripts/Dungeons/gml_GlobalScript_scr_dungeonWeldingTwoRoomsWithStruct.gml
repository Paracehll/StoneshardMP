function scr_dungeonWeldingTwoRoomsWithStruct(arg0, arg1, arg2 = true)
{
    var _firstRoomStruct = ds_map_find_value(arg0, "struct");
    var _secondRoomStruct = ds_map_find_value(arg1, "struct");
    var _firstConnectors = _firstRoomStruct.ConnectorsArray;
    var _secondConnectors = _secondRoomStruct.ConnectorsArray;
    var _isBadRoom = true;
    
    var ShuffleIndex = function(arg0)
    {
        var _arrayIndex = array_create(arg0);
        
        for (var i = 0; i < arg0; i++)
            _arrayIndex[i] = i;
        
        array_shuffle(_arrayIndex);
        return _arrayIndex;
    };
    
    var _exitRandomIndexArray = ShuffleIndex(array_length(_secondConnectors));
    var _exitRandomIndexArraySize = array_length(_exitRandomIndexArray);
    var _firstConnectSize = array_length(_firstConnectors);
    
    for (var i = 0; i < _exitRandomIndexArraySize; i++)
    {
        var _connectId = _exitRandomIndexArray[i];
        var _nextConnect = _secondConnectors[_connectId];
        
        for (var j = 0; j < _firstConnectSize; j++)
        {
            var _currentConnect = _firstConnectors[j];
            _isBadRoom = !scr_dungeonHasFreeSpace(_firstRoomStruct, _secondRoomStruct, _currentConnect, _nextConnect);
            
            if (!_isBadRoom)
            {
                scr_dungeonConnectNode(_firstRoomStruct, _secondRoomStruct, _currentConnect, _nextConnect, arg2);
                return [true, _currentConnect.Type];
            }
            else
            {
                scr_dungeonResetModification(_currentConnect, _secondRoomStruct);
            }
        }
    }
    
    return [false, "north"];
}
