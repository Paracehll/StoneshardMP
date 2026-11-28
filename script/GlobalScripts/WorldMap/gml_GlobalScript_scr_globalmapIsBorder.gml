function scr_globalmapIsBorder(arg0, arg1)
{
    if (0 || global.playerGridX == -4)
        return false;
    else
        return arg0 <= 1 || arg0 >= (global.worldWidth - 2) || arg1 <= 1 || arg1 >= (global.worldHeight - 2);
}
