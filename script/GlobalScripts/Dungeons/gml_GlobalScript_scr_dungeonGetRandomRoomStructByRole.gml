function scr_dungeonGetRandomRoomStructByRole(arg0, arg1 = true, arg2 = -4)
{
    var _struct = undefined;
    var _count = 0;
    
    if (arg2 == -4)
    {
        _struct = ds_unique_object_get(arg0, arg1);
        _struct = _struct[0];
    }
    else
    {
        var _isGoodRoom;
        
        do
        {
            _count++;
            _struct = ds_unique_object_get(arg0, arg1);
            _struct = _struct[0];
            
            if (__is_undefined(_struct) || _count > 10)
                break;
            
            _isGoodRoom = true;
            var _conectors = _struct.ConnectorsArray;
            var _size = array_length(_conectors);
            var _filterSize = array_length(arg2);
            
            for (var k = 0; k < _filterSize; k++)
            {
                var _filterElement = arg2[k];
                var _connectName = scr_dungeonGetNameByIndex(k);
                var _hasConnect = false;
                
                if (_filterElement)
                {
                    for (var i = 0; i < _size; i++)
                    {
                        var _conector = _conectors[i];
                        
                        if (_conector.Type == _connectName)
                        {
                            _hasConnect = true;
                            break;
                        }
                    }
                    
                    if (_hasConnect == false)
                    {
                        _isGoodRoom = false;
                        break;
                    }
                }
            }
        }
        until (_isGoodRoom || __is_undefined(_struct));
    }
    
    if (__is_undefined(_struct))
        return undefined;
    
    var _clone = _struct.Clone();
    return _clone;
}
