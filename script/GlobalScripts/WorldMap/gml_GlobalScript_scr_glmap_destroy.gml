function scr_glmap_destroy()
{
    if (!(0 || global.playerGridX == -4))
    {
        scr_globalmapCacheDestroy();
        scr_globalmapBatchDestroy();
        scr_globalmapFogDestroy();
        scr_globalmapPaperDestroy();
        scr_globalmapMountainsDestroy();
        scr_globalmapCloudsDestroy();
        scr_glmap_destroyGrid();
    }
    
    global.globalMapInit = false;
}
