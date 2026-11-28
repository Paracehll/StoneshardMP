function scr_guiCheckVisibility(arg0)
{
    with (arg0)
    {
        var _baseParentName = "noone";
        
        if (guiBaseParent != -4)
            _baseParentName = object_get_name(guiBaseParent.object_index);
        
        for (var _i = 0; _i < guiChildrenCount; _i++)
            scr_guiCheckVisibility(ds_list_find_value(guiChildrenList, _i));
    }
}
