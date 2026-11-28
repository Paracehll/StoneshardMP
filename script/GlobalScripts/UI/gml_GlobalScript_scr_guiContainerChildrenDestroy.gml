function scr_guiContainerChildrenDestroy(arg0)
{
    with (arg0)
    {
        if (guiType == 0)
        {
            while (guiChildrenCount > 0)
            {
                var _child = ds_list_find_value(guiChildrenList, 0);
                
                if (instance_exists(_child))
                {
                    instance_destroy(_child);
                }
                else
                {
                    ds_list_delete(guiChildrenList, 0);
                    guiChildrenCount--;
                }
            }
        }
        else
        {
            show_error_message("GUI ERROR", "Script guiContainerChildrenDestroy - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
}
