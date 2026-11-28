var _sprite = argument[0];
var _frame = argument[1];
var _xscale = argument[2];
var _yscale = argument[3];
var _color = argument[4];
var _alpha = argument[5];
var _fps = (argument_count > 6) ? argument[6] : undefined;
var _cursor = native_cursor_create_empty();

if (_fps == undefined)
{
    if (sprite_get_speed_type(_sprite) != 0)
        _fps = game_get_speed(gamespeed_fps) * sprite_get_speed(_sprite);
    else
        _fps = sprite_get_speed(_sprite);
}

native_cursor_set_framerate(_cursor, _fps);
native_cursor_add_from_sprite_ext(_cursor, _sprite, _frame, _xscale, _yscale, _color, _alpha);
return _cursor;
