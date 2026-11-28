__show_debug_message("[CAMERA] RESETTING...");
reset = true;
scr_cameraDisplayDataUpdate();
scr_cameraResolutionUpdate();

if (displayMode == "fullscreenExclusive")
{
    displayMode = (os_type == os_windows) ? "fullscreenBorderless" : "windowed";
    resetRepeat = true;
}
else
{
    displayMode = global.displayMode;
    resetRepeat = false;
}

scr_cameraViewUpdate(displayMode);
scr_cameraWindowDataUpdate(displayMode);
alarm[0] = 15;

if (displayMode == "fullscreenExclusive")
{
    alarm[2] = 30;
    alarm[1] = 45;
}
else
{
    alarm[1] = 30;
    alarm[2] = 45;
}

alarm[3] = 60;
alarm[10] = 75;
