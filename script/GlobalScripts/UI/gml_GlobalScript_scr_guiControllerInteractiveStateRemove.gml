function scr_guiControllerInteractiveStateRemove(arg0, arg1)
{
    with (global.guiController)
    {
        var _stateAddList = ds_list_find_value(interactiveAddList, arg1);
        var _stateRemoveList = ds_list_find_value(interactiveRemoveList, arg1);
        var _index = ds_list_find_index(_stateAddList, arg0);
        
        if (_index != -1)
            ds_list_delete(_stateAddList, _index);
        
        _index = ds_list_find_index(_stateRemoveList, arg0);
        
        if (_index == -1)
        {
            if (interactiveFocusID == arg0 && arg1 == 1)
            {
                scr_guiInteractiveEventPerform(arg0, 1);
                interactiveFocusID = -4;
            }
            
            ds_list_add(_stateRemoveList, arg0);
            interactiveRemoveRebuild = true;
        }
    }
}
