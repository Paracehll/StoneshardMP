function scr_slotSaveScreenshotSave(arg0, arg1)
{
    with (o_screenshotSaver)
    {
        screenshotRedraw = true;
        saveDirPath = scr_slotSaveGetPath(arg0, arg1);
    }
}
