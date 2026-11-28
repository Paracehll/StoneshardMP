function draw_cursor_on_gui(arg0 = global.cursor, arg1 = global.cursorIndex)
{
    draw_sprite_ext(arg0, arg1, device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), global.cursorScale, global.cursorScale, 0, c_white, 1);
}
