event_inherited();
alarm[0] = 15;

riverPressetDestroy = function(arg0)
{
    with (arg0)
    {
        var _idsList = __dsDebuggerListCreate();
        
        for (var i = 0; i < ds_list_size(global.campPresset); i++)
        {
            with (ds_list_find_value(global.campPresset, i))
                ds_list_add(_idsList, id);
        }
        
        if (point_distance(x, y, other.x, other.y) < 150)
        {
            if (ds_list_find_index(_idsList, id) == -1)
                instance_destroy();
        }
        
        _idsList = __dsDebuggerListDestroy(_idsList);
    }
};
