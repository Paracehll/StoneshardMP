if (window_has_focus() && ((global.edgeCamera && instance_exists(oCamera)) || (global.displayMode == "fullscreenExclusive" && window_get_fullscreen())))
    display_mouse_lock(window_get_x(), window_get_y(), window_get_width(), window_get_height());
else
    display_mouse_unlock();

var _mouseX = scr_screenX(mouse_x);
var _mouseY = scr_screenY(mouse_y);

if (!window_has_focus() || gameframe_get_drag_flags() != 0 || scr_isInBoundsPoint(_mouseX, _mouseY, edgeOffset, edgeOffset, global.cameraWidth - edgeOffset, global.cameraHeight - edgeOffset))
{
    global.mouse_edge_x = 0;
    global.mouse_edge_y = 0;
}
else
{
    var _direction = point_direction(global.cameraWidth / 2, global.cameraHeight / 2, _mouseX, _mouseY);
    global.mouse_edge_x = lengthdir_x(1, _direction);
    global.mouse_edge_y = lengthdir_y(1, _direction);
}
