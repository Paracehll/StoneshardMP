function scr_caravanFollowerLoyaltyTierGetProgress(arg0, arg1)
{
    var _tierRange = scr_caravanFollowerLoyaltyTierGetRange(arg0);
    var _tierRangeMin = _tierRange[0];
    var _tierRangeMax = _tierRange[1];
    var _progress = 0;
    
    if (_tierRangeMin != -1 && _tierRangeMax != -1)
    {
        if (arg1 < _tierRangeMin)
            _progress = 0;
        else if (arg1 > _tierRangeMax)
            _progress = 100;
        else
            _progress = scr_convertToNewRange(arg1, 0, 100, _tierRangeMin, _tierRangeMax);
    }
    
    return _progress;
}
