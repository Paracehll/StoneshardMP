function scr_smoothSaveAuto()
{
    var _smoothChanger = scr_smoothRoomChange(-4, [4, 6], -1, false);
    
    if (_smoothChanger != -4)
    {
        scr_slotSaveTitleKeyPrepare();
        scr_slotSaveScreenshotPrepare();
        scr_loadingCreate(-4, "N/A", room_speed * 2);
    }
}
