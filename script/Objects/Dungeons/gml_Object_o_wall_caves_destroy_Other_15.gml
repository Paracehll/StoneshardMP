is_destroy = true;
var _x = x - sprite_get_xoffset(sprite_index);
var _y = y - sprite_get_yoffset(sprite_index);
var _startX = _x - 13;
var _startY = _y - 13;
var _endX = _x + sprite_width + 13;
var _endY = _y + sprite_height + 13;
var _list = __dsDebuggerListCreate();
var _wallToDestroy = collision_rectangle_list(_startX, _startY, _endX, _endY, o_wall_caves_destroy, false, true, _list, false);

if (_wallToDestroy > 0)
{
    for (var i = 0; i < _wallToDestroy; i++)
    {
        with (ds_list_find_value(_list, i))
        {
            if (!is_destroy)
                event_user(5);
        }
    }
}

_list = __dsDebuggerListDestroy(_list);
alarm[5] = 2;
