function scr_lightOccludersListSort(arg0)
{
    if (ds_list_size(arg0) > 0)
    {
        var _occludersArray = scr_instancesArraySortDepth(scr_list_copy_to_array(arg0));
        __dsDebuggerListClear(arg0);
        scr_array_copy_to_list(_occludersArray, arg0);
    }
}
