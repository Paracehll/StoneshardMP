function scr_guiPersistentUpdate(arg0, arg1)
{
    with (arg0)
    {
        persistent = arg1;
        
        if (guiType == 0)
        {
            for (var _i = 0; _i < guiChildrenCount; _i++)
                scr_guiPersistentUpdate(ds_list_find_value(guiChildrenList, _i), arg1);
        }
    }
}
