function scr_cameraDisplayVsyncUpdate(arg0)
{
    var _vsync = (arg0 == "fullscreenExclusive") ? global.vsync : false;
    display_reset(0, _vsync);
    __show_debug_message("[CAMERA - DISPLAY] VSYNC UPDATED: " + string(_vsync));
}
