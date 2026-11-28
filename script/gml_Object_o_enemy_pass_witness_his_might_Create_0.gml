event_inherited();
scr_skill_atr("witness_his_might");

find_unic_ally = function()
{
    if (!instance_exists(owner))
        return 0;
    
    var _unic_list = __dsDebuggerListCreate();
    
    with (o_proselyte)
    {
        if (id != other.owner && scr_tile_distance(id, other.owner) <= other.owner.VSN)
        {
            if (ds_list_find_index(_unic_list, object_index) < 0)
                ds_list_add(_unic_list, object_index);
        }
    }
    
    var _size = ds_list_size(_unic_list);
    _unic_list = __dsDebuggerListDestroy(_unic_list);
    return _size;
};
