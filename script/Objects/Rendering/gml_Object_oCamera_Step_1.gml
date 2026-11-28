if (global.devCamera)
{
    if (!global.consoleEnabled)
    {
        var _keyboardCheckX = keyboard_check(vk_right) - keyboard_check(vk_left);
        var _keyboardCheckY = keyboard_check(vk_down) - keyboard_check(vk_up);
        devCameraSpeedX = lerp(devCameraSpeedX, _keyboardCheckX * global.devCameraSpeed, 0.2);
        devCameraSpeedY = lerp(devCameraSpeedY, _keyboardCheckY * global.devCameraSpeed, 0.2);
        x += devCameraSpeedX;
        y += devCameraSpeedY;
        scr_camera_drag_set(true, false, false);
    }
    
    exit;
}

if (global.returnCamera && (instance_exists(o_player) && o_player.path != -1))
{
    scr_camera_drag_reset();
    exit;
}

var _backgroundExists = !ignoreMenusBackground && instance_exists(o_menusBackground);
var _invisibleSkillExists = !ignoreInvisibleSkills && instance_exists(o_invisible_skill);
var _cutsceneExists = !ignoreCutscene && scr_is_cutscene();
var _canSelect = ignoreGUI || can_select_gui();
var _canPress = ignoreGUI || can_press_gui();

if (drag)
{
    if (_backgroundExists || _invisibleSkillExists || !scr_check_keyboard_array(25))
    {
        scr_camera_drag_set(true, false, false);
    }
    else
    {
        dragOffsetX = -global.guiMouseDeltaX;
        dragOffsetY = -global.guiMouseDeltaY;
    }
    
    exit;
}

if (edge)
{
    if (_backgroundExists || _invisibleSkillExists || (global.mouse_edge_x == 0 && global.mouse_edge_y == 0))
        scr_camera_drag_set(true, false, false);
    
    exit;
}

if (_canSelect && !_backgroundExists && !_invisibleSkillExists && !_cutsceneExists)
{
    if (_canPress && scr_check_keyboard_pressed_array(25))
        scr_camera_drag_set(true, true, false);
    else if (global.edgeCamera && (global.mouse_edge_x != 0 || global.mouse_edge_y != 0))
        scr_camera_drag_set(true, false, true);
}
