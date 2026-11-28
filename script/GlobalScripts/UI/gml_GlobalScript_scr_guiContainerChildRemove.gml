function scr_guiContainerChildRemove(arg0, arg1)
{
    with (arg0)
    {
        if (guiType == 0)
        {
            var _index = ds_list_find_index(guiChildrenList, arg1);
            
            if (_index != -1)
            {
                with (arg1)
                {
                    scr_guiContainerRebuild(guiBaseParent);
                    scr_guiParentsUpdate(-4, id);
                    scr_guiPersistentUpdate(id, false);
                }
                
                ds_list_delete(guiChildrenList, _index);
                guiChildrenCount--;
            }
        }
        else
        {
            show_error_message("GUI ERROR", "Script guiContainerChildRemove - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
}
