function scr_guiInteractiveStateUpdate(arg0)
{
    with (arg0)
    {
        for (var _i = 1; _i < argument_count; _i++)
        {
            var _state = argument[_i];
            
            if (ds_list_find_index(guiInteractiveStatesList, _state) == -1)
                ds_list_add(guiInteractiveStatesList, _state);
        }
        
        guiInteractiveStatesCount = ds_list_size(guiInteractiveStatesList);
        
        if (guiInteractiveEvent != -4)
            scr_guiControllerInteractiveAdd(id);
    }
}
