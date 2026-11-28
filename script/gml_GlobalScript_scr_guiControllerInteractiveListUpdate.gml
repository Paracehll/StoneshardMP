function scr_guiControllerInteractiveListUpdate()
{
    with (global.guiController)
    {
        if (interactiveAddRebuild)
        {
            var _timer = get_timer();
            
            for (var _i = 0; _i < interactiveListCount; _i++)
            {
                var _stateAddList = ds_list_find_value(interactiveAddList, _i);
                var _stateAddListSize = ds_list_size(_stateAddList);
                
                if (!_stateAddListSize)
                    continue;
                
                var _stateList = ds_list_find_value(interactiveList, _i);
                
                for (var _j = 0; _j < _stateAddListSize; _j++)
                {
                    var _id = ds_list_find_value(_stateAddList, _j);
                    var _index = ds_list_find_index(_stateList, _id);
                    
                    if (_index == -1)
                        ds_list_add(_stateList, _id);
                }
                
                __dsDebuggerListClear(_stateAddList);
            }
            
            interactiveAddRebuild = false;
        }
        
        if (interactiveRemoveRebuild)
        {
            var _timer = get_timer();
            
            for (var _i = 0; _i < interactiveListCount; _i++)
            {
                var _stateRemoveList = ds_list_find_value(interactiveRemoveList, _i);
                var _stateRemoveListSize = ds_list_size(_stateRemoveList);
                
                if (!_stateRemoveListSize)
                    continue;
                
                var _stateList = ds_list_find_value(interactiveList, _i);
                
                for (var _j = 0; _j < _stateRemoveListSize; _j++)
                {
                    var _id = ds_list_find_value(_stateRemoveList, _j);
                    var _index = ds_list_find_index(_stateList, _id);
                    
                    if (_index != -1)
                        ds_list_delete(_stateList, _index);
                }
                
                __dsDebuggerListClear(_stateRemoveList);
            }
            
            interactiveRemoveRebuild = false;
        }
    }
}
