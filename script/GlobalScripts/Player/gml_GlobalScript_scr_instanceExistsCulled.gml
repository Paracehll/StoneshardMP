function scr_instanceExistsCulled(arg0)
{
    var _exists = false;
    
    with (o_cullingController)
        _exists = ds_list_find_index(deactivatedInstancesList, arg0) != -1;
    
    return _exists;
}
