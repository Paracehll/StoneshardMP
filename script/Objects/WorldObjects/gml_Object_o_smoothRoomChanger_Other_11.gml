global.is_load_game = false;
global.globalmaptest = 1;

if (global.globalMapInit)
{
    scr_newGame();
    roomNext = 130;
    
    with (overlay)
    {
        drawText = true;
        text = ds_list_find_value(global.button_hover, 87);
        roomStartAlarm = room_speed * 5;
        roomStartAlphaShift = 0.025;
    }
    
    instance_destroy(o_loading);
}
else
{
    global.playerGridX = 0;
    global.playerGridY = 0;
    scr_saveDataMapInit();
    roomNext = 203;
}
