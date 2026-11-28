function scr_globalmapPaperIsInBounds(arg0, arg1, arg2, arg3)
{
    for (var _i = arg0; _i < arg1; _i++)
    {
        for (var _j = arg2; _j < arg3; _j++)
        {
            if (scr_globalmapPaperExists(_i, _j, true))
                return true;
        }
    }
    
    return false;
}
