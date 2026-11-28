function scr_guiContainerChildAdd(arg0, arg1)
{
    with (arg0)
    {
        if (guiType == 0)
        {
            var _index = ds_list_find_index(guiChildrenList, arg1);
            
            if (_index == -1)
            {
                with (arg1)
                {
                    scr_guiContainerChildRemove(guiParent, id);
                    scr_guiParentsUpdate(arg0, id);
                    scr_guiPersistentUpdate(id, other.persistent);
                    scr_guiContainerRebuild(guiBaseParent);
                }
                
                ds_list_add(guiChildrenList, arg1);
                guiChildrenCount++;
            }
        }
        else
        {
            show_error_message("GUI ERROR", "Script guiContainerChildAdd - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
}
