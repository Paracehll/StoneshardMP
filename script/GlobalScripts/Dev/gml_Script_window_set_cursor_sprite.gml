var c0 = global.__native_cursor_compat_current;
var c1 = native_cursor_create_from_sprite(argument0, argument1);
global.__native_cursor_compat_current = c1;
native_cursor_set(c1);

if (c0 != undefined)
    native_cursor_destroy(c0);
