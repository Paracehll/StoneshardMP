function scr_guiContainerChildrenFindFurthest(arg0, arg1)
{
    var _furthest = -4;
    
    with (arg0)
    {
        if (guiType == 0)
        {
            var _i = guiChildrenCount - 1;
            
            while (_i >= 0)
            {
                with (ds_list_find_value(guiChildrenList, _i))
                {
                    if (guiType == 0)
                        _furthest = scr_guiContainerChildrenFindFurthest(id, arg1);
                    else if (object_index == arg1 || object_is_ancestor(object_index, arg1))
                        _furthest = id;
                }
                
                if (_furthest != -4)
                    break;
                
                _i--;
            }
        }
        else
        {
            show_error_message("GUI ERROR", "guiContainerChildrenFindFurthest - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
    
    return _furthest;
}
