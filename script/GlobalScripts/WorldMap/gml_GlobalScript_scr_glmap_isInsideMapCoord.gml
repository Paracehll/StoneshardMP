function scr_glmap_isInsideMapCoord(arg0, arg1)
{
    return arg0 > 1 && arg0 < (global.worldWidth - 2) && arg1 > 1 && arg1 < (global.worldHeight - 2);
}
