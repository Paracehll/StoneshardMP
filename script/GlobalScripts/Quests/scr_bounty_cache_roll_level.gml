function scr_bounty_cache_roll_level()
{
    var _rank = clamp(round(argument[0]), 0, 7);
    var _weights = [[35, 30, 20, 10, 4, 1], [25, 30, 25, 13, 6, 1], [15, 25, 30, 20, 8, 2], [8, 17, 30, 30, 12, 3], [5, 10, 22, 35, 23, 5], [3, 6, 15, 35, 33, 8], [2, 4, 10, 28, 44, 12], [1, 3, 8, 23, 50, 15]];
    var _roll = irandom(99);
    var _threshold = 0;
    
    for (var _level = 1; _level <= 6; _level++)
    {
        _threshold += _weights[_rank][_level - 1];
        
        if (_roll < _threshold)
            return _level;
    }
    
    return 6;
}
