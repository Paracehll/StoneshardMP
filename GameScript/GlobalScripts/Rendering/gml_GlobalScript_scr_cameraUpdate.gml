global.cameraX = 0;
global.cameraY = 0;
global.cameraPreviousX = -999999;
global.cameraPreviousY = -999999;

function scr_cameraUpdate(arg0, arg1, arg2 = false)
{
    global.cameraX = math_fraction(arg0, global.cameraScale);
    global.cameraY = math_fraction(arg1, global.cameraScale);
    
    if (arg2 || (global.cameraX != global.cameraPreviousX || global.cameraY != global.cameraPreviousY))
    {
        camera_set_view_pos(global.cameraMain, global.cameraX - global.gameframe_offset_left, global.cameraY - global.gameframe_offset_top);
        camera_set_view_pos(global.cameraGUI, -5000 - global.gameframe_offset_left, -5000 - global.gameframe_offset_top);
        camera_set_view_pos(global.cameraSurface, global.cameraX, global.cameraY);
        global.cameraPreviousX = global.cameraX;
        global.cameraPreviousY = global.cameraY;
    }
}
