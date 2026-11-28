function scr_slotSaveScreenshotPrepare()
{
    instance_destroy(o_screenshotSaver);
    instance_create_depth(-50, -50, 0, o_screenshotSaver);
}
