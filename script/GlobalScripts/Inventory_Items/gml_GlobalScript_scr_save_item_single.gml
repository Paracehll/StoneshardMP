function scr_save_item_single(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
{
    var _item = __dsDebuggerListCreate();
    ds_map_delete(arg1, "Name");
    ds_map_replace(arg1, "charge", arg5);
    ds_list_add(_item, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    ds_list_mark_as_map(_item, ds_list_size(_item) - 9);
    return _item;
}
