function scr_camera_shake(arg0)
{
    if (global.screenshake)
    {
        with (oCamera)
            diss += arg0;
    }
}
