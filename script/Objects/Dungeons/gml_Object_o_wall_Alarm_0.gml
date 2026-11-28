scr_normalizeImageScale();
var _list = __dsDebuggerListCreate();
var _num = collision_rectangle_list(x + 1, y + 1, (x + 26) - 1, (y + 26) - 1, o_wall_parent, false, true, _list, false);

if (_num > 0 && image_index == 0)
{
    _list = __dsDebuggerListDestroy(_list);
    instance_destroy();
    exit;
}

_list = __dsDebuggerListDestroy(_list);
