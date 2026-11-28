global.cameraMain = -4;
global.cameraSurface = -4;
global.cameraGUI = -4;
global.cameraCurrent = -4;

function scr_cameraCreate()
{
    global.cameraMain = camera_create_view(0, 0, 0, 0);
    global.cameraGUI = camera_create_view(0, 0, 0, 0);
    global.cameraSurface = camera_create_view(0, 0, 0, 0);
    global.cameraCurrent = global.cameraMain;
}
