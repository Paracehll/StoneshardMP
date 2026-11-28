var _list = __dsDebuggerListCreate();
var _objs = collision_rectangle_list(x + 1, y + 1, (x + 26) - 1, (y + 26) - 1, o_wall, false, true, _list, false);

for (var i = 0; i < _objs; i++)
{
    var obj = ds_list_find_value(_list, i);
    
    if (obj.image_index == 0)
        instance_destroy(obj);
}

_list = __dsDebuggerListDestroy(_list);
