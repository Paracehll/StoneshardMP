var c0 = global.__native_cursor_compat_current;
var c1 = native_cursor_create_from_sprite_ext(argument0, argument1, argument2, argument3, argument4, argument5);
global.__native_cursor_compat_current = c1;
native_cursor_set(c1);

if (c0 != undefined)
    native_cursor_destroy(c0);
