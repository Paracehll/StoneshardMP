function scr_guiParentsUpdate(arg0, arg1)
{
    with (arg1)
    {
        guiParent = arg0;
        guiBaseParent = scr_guiFindBaseParent(guiParent);
        guiVisibleAreaParent = scr_guiFindVisibleAreaParent(guiParent);
        
        if (guiType == 0)
        {
            for (var _i = 0; _i < guiChildrenCount; _i++)
                scr_guiParentsUpdate(id, ds_list_find_value(guiChildrenList, _i));
        }
    }
}
