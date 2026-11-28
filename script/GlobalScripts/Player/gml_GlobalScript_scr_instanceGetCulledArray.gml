function scr_instanceGetCulledArray(arg0, arg1, arg2 = -1)
{
    if (arg2 == -1)
        arg2 = [];
    
    with (o_cullingController)
    {
        var _instancesList = -1;
        var _instancesListSize = 0;
        
        switch (arg1)
        {
            case 2:
                _instancesList = hiddenInstancesList;
                _instancesListSize = hiddenInstancesListSize;
                break;
            
            case 1:
                _instancesList = deactivatedInstancesList;
                _instancesListSize = deactivatedInstancesListSize;
                break;
        }
        
        if (_instancesList != -1)
        {
            for (var _i = 0; _i < _instancesListSize; _i++)
            {
                var _instanceID = ds_list_find_value(_instancesList, _i);
                
                if (object_is_array(_instanceID.object_index, arg0))
                    array_push(arg2, _instanceID);
            }
        }
    }
    
    return arg2;
}
