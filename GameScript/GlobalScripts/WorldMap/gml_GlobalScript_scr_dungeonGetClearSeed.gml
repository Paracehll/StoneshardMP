function scr_dungeonGetClearSeed(arg0 = 1)
{
    var _clearSeed = "";
    
    for (var i = 0; i < arg0; i++)
    {
        var _pref = (i == (arg0 - 1)) ? "" : "<";
        _clearSeed += (string(-4) + _pref);
    }
    
    return _clearSeed;
}
