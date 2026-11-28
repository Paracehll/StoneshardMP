if (global.__console_font_mode == 0)
{
    debug_print("Using the main game console font");
    input.current_font = global.f_dmg;
}
else if (global.__console_font_mode == 1)
{
    debug_print("Using monospace console font");
    input.current_font = 4;
}
