function scr_guiContainerChildrenFindNearest(arg0, arg1)
{
    var _nearest = -4;
    
    with (arg0)
    {
        if (guiType == 0)
        {
            for (var _i = 0; _i < guiChildrenCount; _i++)
            {
                with (ds_list_find_value(guiChildrenList, _i))
                {
                    if (guiType == 0)
                        _nearest = scr_guiContainerChildrenFindNearest(id, arg1);
                    else if (object_index == arg1 || object_is_ancestor(object_index, arg1))
                        _nearest = id;
                }
                
                if (_nearest != -4)
                    break;
            }
        }
        else
        {
            show_error_message("GUI ERROR", "guiContainerChildrenFindNearest - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
    
    return _nearest;
}
