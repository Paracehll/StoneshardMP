function scr_items_sort(arg0)
{
    if (is_array(arg0))
    {
        var _arrayLength = array_length(arg0);
        var _itemsArray = -4;
        var _itemsArrayLength = 0;
        
        var _compareFunctionWidest = function(arg0, arg1)
        {
            return sign(argument1[1][0] - argument0[1][0]);
        };
        
        var _compareFunctionTallest = function(arg0, arg1)
        {
            return sign(argument1[1][1] - argument0[1][1]);
        };
        
        var _compareFunctionSquare = function(arg0, arg1)
        {
            return sign((argument1[1][0] * argument1[1][1]) - (argument0[1][0] * argument0[1][1]));
        };
        
        for (var _i = 0; _i < _arrayLength; _i++)
        {
            var _itemID = argument0[_i];
            var _itemTag = string(ds_map_find_value(_itemID.data, "idName"));
            var _found = false;
            var _j = 0;
            
            while (_j < _itemsArrayLength)
            {
                if (_itemTag == _itemsArray[_j][0])
                {
                    array_push(_itemsArray[_j][2], _itemID);
                    _found = true;
                    break;
                }
                else
                {
                    _j++;
                }
            }
            
            if (!_found)
            {
                _itemsArray[_itemsArrayLength][0] = _itemTag;
                _itemsArray[_itemsArrayLength][1] = [_itemID.cells_x, _itemID.cells_y];
                _itemsArray[_itemsArrayLength][2] = [_itemID];
                _itemsArrayLength++;
            }
        }
        
        array_sort(_itemsArray, _compareFunctionWidest);
        array_sort(_itemsArray, _compareFunctionTallest);
        array_sort(_itemsArray, _compareFunctionSquare);
        
        var _compareFreshAscending = function(arg0, arg1)
        {
            var fa = ds_map_find_value(arg0.data, "Fresh");
            var fb = ds_map_find_value(arg1.data, "Fresh");
            return sign(fa - fb);
        };
        
        for (var i = 0; i < _itemsArrayLength; i++)
        {
            var _group = _itemsArray[i][2];
            var _firstItem = _group[0];
            var _fresh = ds_map_find_value(_firstItem.data, "Fresh");
            
            if (!is_undefined(_fresh))
                array_sort(_group, _compareFreshAscending);
        }
        
        return _itemsArray;
    }
}
