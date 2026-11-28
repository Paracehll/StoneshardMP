global.is_load_game = true;
global.globalmaptest = 2;

if (!global.slotLoaded)
{
    if (scr_slotIsPrologue(ds_map_find_value(global.slotsMap, "lastCharacter")))
    {
        global.playerGridX = -4;
        global.playerGridY = -4;
    }
    else
    {
        global.playerGridX = 0;
        global.playerGridY = 0;
    }
    
    scr_saveDataMapInit();
    global.globalMapInit = false;
}

if (global.slotLoaded)
{
    if (global.globalMapInit || (0 || global.playerGridX == -4))
    {
        scr_loadGame();
        
        with (overlay)
            roomStartAlarm = room_speed * 2;
    }
    else
    {
        roomNext = 203;
    }
}
else
{
    event_user(8);
}
