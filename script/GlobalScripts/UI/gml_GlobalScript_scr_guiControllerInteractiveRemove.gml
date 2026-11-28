function scr_guiControllerInteractiveRemove(arg0)
{
    with (arg0)
    {
        switch (guiType)
        {
            case 0:
                for (var _i = 0; _i < guiChildrenCount; _i++)
                    scr_guiControllerInteractiveRemove(ds_list_find_value(guiChildrenList, _i));
                
                break;
            
            case 1:
                if (guiInteractiveEvent != -4)
                {
                    for (var _i = 0; _i < guiInteractiveStatesCount; _i++)
                        scr_guiControllerInteractiveStateRemove(id, ds_list_find_value(guiInteractiveStatesList, _i));
                }
                
                break;
        }
    }
}
