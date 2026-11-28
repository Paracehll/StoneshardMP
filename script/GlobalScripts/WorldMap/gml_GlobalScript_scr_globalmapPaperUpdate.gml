function scr_globalmapPaperUpdate(arg0, arg1, arg2 = true)
{
    if (!(0 || global.playerGridX == -4))
        scr_globalmapPaperUpdateArray([arg0, arg1], arg2);
}
