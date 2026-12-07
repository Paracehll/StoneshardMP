var c0 = global.__native_cursor_compat_current;
global.__native_cursor_compat_current = undefined;
native_cursor_reset();

if (c0 != undefined)
    native_cursor_destroy(c0);
