if (!position_meeting(mouse_x, mouse_y, object_index) && _inFocus)
{
    _inFocus = false;
    c_focus = make_colour_rgb(67, 66, 77);
}
