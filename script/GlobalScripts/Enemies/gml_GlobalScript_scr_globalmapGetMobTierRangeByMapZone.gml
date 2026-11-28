function scr_globalmapGetMobTierRangeByMapZone(arg0, arg1 = false)
{
    var _lvl = scr_atr("LVL");
    var _min = 1;
    var _max = 2;
    
    switch (arg0)
    {
        case "map_mannshire":
            _min = arg1 ? 3 : 1;
            _max = (_lvl < 12) ? 2 : 3;
            break;
        
        case "map_plaguevillage":
            _min = arg1 ? 3 : 2;
            _max = (_lvl < 17) ? 3 : 4;
            break;
        
        case "map_brynn":
            _min = arg1 ? 5 : 2;
            
            if (_lvl < 12)
                _max = 2;
            else if (_lvl < 16)
                _max = 3;
            else if (_lvl < 22)
                _max = 4;
            else
                _max = 5;
            
            break;
        
        case "map_rottenwillow":
            _min = arg1 ? 4 : 2;
            
            if (_lvl < 17)
                _max = 3;
            else
                _max = 4;
            
            break;
        
        case "map_oldhomestead":
            _min = arg1 ? 5 : 2;
            
            if (_lvl < 17)
                _max = 3;
            else if (_lvl < 22)
                _max = 4;
            else
                _max = 5;
            
            break;
        
        case "map_freevalley":
            _min = arg1 ? 4 : 2;
            
            if (_lvl < 12)
                _max = 2;
            else if (_lvl < 16)
                _max = 3;
            else
                _max = 4;
            
            break;
        
        case "None":
            _min = 1;
            
            if (_lvl <= 12)
                _max = 2;
            else if (_lvl <= 16)
                _max = 3;
            else if (_lvl <= 22)
                _max = 4;
            else
                _max = 5;
            
            break;
        
        case "map_osbrook":
        default:
            _min = 1;
            _max = (_lvl <= 6) ? 1 : 2;
            break;
    }
    
    return new Range(_min, _max);
}
