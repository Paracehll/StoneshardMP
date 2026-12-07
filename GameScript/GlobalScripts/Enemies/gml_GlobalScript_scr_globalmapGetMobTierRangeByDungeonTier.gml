function scr_globalmapGetMobTierRangeByDungeonTier(arg0)
{
    var _min = 1;
    var _max = 1;
    
    switch (arg0)
    {
        case 2:
            _max = 2;
            break;
        
        case 3:
            _min = 2;
            _max = 3;
            break;
        
        case 4:
            _min = 3;
            _max = 4;
            break;
        
        case 5:
            _min = 4;
            _max = 5;
            break;
        
        case 1:
        default:
            _min = 1;
            _max = 1;
            break;
    }
    
    var _range = new Range(_min, _max);
    return _range;
}
