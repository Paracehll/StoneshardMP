var _sprite = argument[0];
var _frame = (argument_count > 1) ? argument[1] : undefined;
var _fps = (argument_count > 2) ? argument[2] : undefined;
return native_cursor_create_from_sprite_ext(_sprite, _frame, 1, 1, 16777215, 1, _fps);
