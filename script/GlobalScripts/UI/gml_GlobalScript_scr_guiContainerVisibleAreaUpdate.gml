function scr_guiContainerVisibleAreaUpdate(arg0, arg1 = 0, arg2 = 0, arg3 = true)
{
    with (arg0)
    {
        if (guiType == 0)
        {
            guiVisibleAreaWidth = arg1;
            guiVisibleAreaHeight = arg2;
            guiVisibleAreaUpdate = arg3;
            
            for (var _i = 0; _i < guiChildrenCount; _i++)
                scr_guiVisibleAreaParentUpdate(id, ds_list_find_value(guiChildrenList, _i));
        }
        else
        {
            show_error_message("GUI ERROR", "guiContainerVisibleAreaUpdate - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
}
