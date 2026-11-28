function scr_guiInteractiveStateAdd(arg0)
{
    with (arg0)
    {
        for (var _i = 1; _i < argument_count; _i++)
        {
            var _state = argument[_i];
            var _index = ds_list_find_index(guiInteractiveStatesList, _state);
            
            if (_index == -1)
                ds_list_add(guiInteractiveStatesList, _state);
        }
        
        if (guiInteractiveEvent != -4)
        {
            for (var _i = 1; _i < argument_count; _i++)
            {
                var _state = argument[_i];
                scr_guiControllerInteractiveStateAdd(id, _state);
            }
        }
        
        guiInteractiveStatesCount = ds_list_size(guiInteractiveStatesList);
    }
}
