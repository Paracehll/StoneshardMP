global.debug_overlay_state = false;

function __show_debug_overlay(arg0)
{
    global.debug_overlay_state = arg0;
    show_debug_overlay(arg0);
}

function get_debug_overlay()
{
    return global.debug_overlay_state;
}
