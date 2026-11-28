function __gameframe_set_shadow(arg0)
{
    if (global.gameframe_alpha == 1)
    {
        __show_debug_message("[Gameframe] setShadow: true");
        gameframe_set_shadow(true);
    }
    else
    {
        __show_debug_message("[Gameframe] setShadow: false");
        gameframe_set_shadow(false);
    }
}
