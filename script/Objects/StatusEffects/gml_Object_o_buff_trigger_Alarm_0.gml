if (image_xscale < 0)
{
    image_xscale = abs(image_xscale);
    x -= sprite_width;
}

if (image_yscale < 0)
{
    image_yscale = abs(image_yscale);
    y -= sprite_height;
}

x = (x div 26) * 26;
y = (y div 26) * 26;
var _width = (bbox_right - bbox_left) div 26;
var _height = (bbox_bottom - bbox_top) div 26;
var _list = __dsDebuggerListCreate();
__dsDebuggerListClear(_list);
var _num = collision_rectangle_list(x + 1, y + 1, (x + (_width * 26)) - 1, (y + (_height * 26)) - 1, target, false, true, _list, false);

for (var i = 0; i < _num; i++)
{
    with (ds_list_find_value(_list, i))
    {
        scr_effect_create(other.buff, other.duration, id, id);
        isAscension = true;
    }
}

_list = __dsDebuggerListDestroy(_list);
