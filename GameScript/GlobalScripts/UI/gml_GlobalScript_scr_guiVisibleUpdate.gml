function scr_guiVisibleUpdate(arg0, arg1)
{
    with (arg0)
    {
        if (guiVisibility)
        {
            guiVisible = arg1;
            visible = arg1;
        }
        else
        {
            guiVisible = false;
            visible = false;
        }
        
        if (guiType == 0)
        {
            for (var _i = 0; _i < guiChildrenCount; _i++)
                scr_guiVisibleUpdate(ds_list_find_value(guiChildrenList, _i), arg1);
        }
    }
}
