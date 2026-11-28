var _mouseWheel = mouse_wheel_up() - mouse_wheel_down();

if (global.consoleEnabled)
    _mouseWheel = 0;

if (_mouseWheel != 0)
{
    with (buttonsContainer)
        scr_guiLayoutOffsetUpdate(id, guiLayoutOffsetLeft, -clamp(abs(guiLayoutOffsetTop) + (_mouseWheel * 10), 0, guiHeight - global.cameraHeight));
}
