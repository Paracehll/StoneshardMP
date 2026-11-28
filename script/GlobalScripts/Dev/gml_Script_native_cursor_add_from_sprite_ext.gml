var _cursor = argument0;
var _sprite = argument1;
var _frame = argument2;
var _xscale = argument3;
var _yscale = argument4;
var _color = argument5;
var _alpha = argument6;
var _width = sprite_get_width(_sprite);
var _height = sprite_get_height(_sprite);
var _surf = surface_create(ceil(_width * _xscale), ceil(_height * _yscale));
var _xoffset = sprite_get_xoffset(_sprite) * _xscale;
var _yoffset = sprite_get_yoffset(_sprite) * _yscale;
var _start, _end;

if (_frame == undefined)
{
    _start = 0;
    _end = sprite_get_number(_sprite) - 1;
}
else
{
    _start = _frame;
    _end = _frame;
}

for (var i = _start; i <= _end; i++)
{
    surface_set_target(_surf);
    draw_clear_alpha(c_black, 0);
    gpu_set_blendmode_ext(bm_one, bm_zero);
    draw_sprite_ext(_sprite, i, _xoffset, _yoffset, _xscale, _yscale, 0, _color, _alpha);
    __gpu_set_blendmode(0);
    __surface_reset_target();
    native_cursor_add_from_surface(_cursor, _surf, _xoffset, _yoffset);
}

surface_free(_surf);
