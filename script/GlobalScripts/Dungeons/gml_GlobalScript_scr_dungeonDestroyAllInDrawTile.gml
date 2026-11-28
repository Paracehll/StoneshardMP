function scr_dungeonDestroyAllInDrawTile(arg0, arg1)
{
    var _list = __dsDebuggerListCreate();
    var _num = collision_rectangle_list((arg0 * 26) + 1, (arg1 * 26) + 1, ((arg0 * 26) + 26) - 1, ((arg1 * 26) + 26) - 1, o_barrier, false, true, _list, false);
    
    for (var i = 0; i < _num; i++)
    {
        with (ds_list_find_value(_list, i))
            instance_destroy(id);
    }
    
    _list = __dsDebuggerListDestroy(_list);
}
