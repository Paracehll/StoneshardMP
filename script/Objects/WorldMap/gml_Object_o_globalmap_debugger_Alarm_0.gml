if (stresstestCount < 100)
{
    scr_glmap_destroyGrid();
    scr_saveDataMapInit();
    room_restart();
    stresstestCount++;
    alarm[0] = 20;
}
