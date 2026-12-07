draw_sprite_ext(sprite_index, image_index, x, y, 2, 2, 0, c_white, 1);

if (drawText)
{
    var _isPressed = image_index == 1;
    var _yOffset = _isPressed * 1;
    var _alphaOffset = _isPressed * 0.5;
    draw_set_alpha(image_alpha - _alphaOffset);
    scr_drawText(x, y + _yOffset, _text, textColor, 1, 1, global.f_digits, 1);
    draw_set_alpha(1);
}

if (position_meeting(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), id))
{
    if (is_activate)
    {
        image_index = 2;
        enter = true;
    }
    
    if (mouse_press)
    {
        image_index = 1;
        pressed = true;
    }
    
    if (!mouse_press && is_activate && pressed)
    {
        image_index = 2;
        event_user(0);
        pressed = false;
    }
}
else
{
    image_index = 0;
    enter = false;
    pressed = false;
    mouse_press = false;
}
