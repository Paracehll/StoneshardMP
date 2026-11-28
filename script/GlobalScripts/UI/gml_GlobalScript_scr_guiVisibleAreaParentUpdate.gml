function scr_guiVisibleAreaParentUpdate(arg0, arg1)
{
    with (arg1)
    {
        guiVisibleAreaParent = scr_guiFindVisibleAreaParent(arg0);
        
        if (guiType == 0)
        {
            for (var _i = 0; _i < guiChildrenCount; _i++)
                scr_guiVisibleAreaParentUpdate(id, ds_list_find_value(guiChildrenList, _i));
        }
    }
}
