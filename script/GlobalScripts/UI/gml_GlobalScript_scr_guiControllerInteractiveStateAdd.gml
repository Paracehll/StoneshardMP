function scr_guiControllerInteractiveStateAdd(arg0, arg1)
{
    with (global.guiController)
    {
        var _stateRemoveList = ds_list_find_value(interactiveRemoveList, arg1);
        var _stateAddList = ds_list_find_value(interactiveAddList, arg1);
        var _index = ds_list_find_index(_stateRemoveList, arg0);
        
        if (_index != -1)
            ds_list_delete(_stateRemoveList, _index);
        
        _index = ds_list_find_index(_stateAddList, arg0);
        
        if (_index == -1)
        {
            ds_list_add(_stateAddList, arg0);
            interactiveAddRebuild = true;
        }
    }
}
