function scr_stack_add()
{
    var _id = argument[0];
    var _amount = argument[1];
    var _currentStack = _id.stack;
    var _stackLimit = _id.stack_limit;
    var _instancesArray = [_id];
    var _indexArray = 1;
    
    if ((_currentStack + _amount) > _stackLimit)
    {
        var _currentStackAdd = _stackLimit - _currentStack;
        _id.stack += _currentStackAdd;
        _amount -= _currentStackAdd;
        var _instancesCount = ceil(_amount / _stackLimit);
        
        while (_instancesCount)
        {
            var _instanceID;
            
            with (owner)
                _instanceID = scr_inventory_add_item(_id.object_index);
            
            with (_instanceID)
            {
                stack = floor(min(_stackLimit, _amount));
                
                if (stack < 5)
                    i_index = stack - 1;
                else
                    i_index = 4 + ((stack * (i_number - 5)) / stack_limit);
            }
            
            _amount -= _stackLimit;
            _instancesArray[_indexArray] = _instanceID;
            _indexArray++;
            _instancesCount--;
        }
    }
    else
    {
        _id.stack = _currentStack + _amount;
    }
    
    return _instancesArray;
}
