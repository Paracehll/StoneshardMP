event_inherited();
scr_perkTriggerAdd(UnknownEnum.Value_15, function(arg0, arg1)
{
    if (!instance_exists(arg0))
        exit;
    
    var _player_lvl = scr_atr("LVL");
    arg1.increment(0.4 + (0.02 * _player_lvl));
});
scr_perkTriggerAdd(UnknownEnum.Value_16, function(arg0, arg1)
{
    arg1.increment(1);
});
scr_perkTriggerAdd(UnknownEnum.Value_17, function(arg0, arg1)
{
    var _lvl = scr_atr("LVL");
    var _tier = 1;
    
    if (_lvl >= 6)
        _tier = 2;
    
    if (_lvl >= 12)
        _tier = 3;
    
    if (_lvl >= 17)
        _tier = 4;
    
    if (_lvl >= 25)
        _tier = 5;
    
    var _gain = max((arg0.Tier - _tier) * 0.33, 0);
    arg1.multiply(1 + _gain);
});
scr_perkTriggerAdd(UnknownEnum.Value_18, function(arg0, arg1)
{
    arg1.increment(min(arg0 * 0.2, 1));
});

enum UnknownEnum
{
    Value_15 = 15,
    Value_16,
    Value_17,
    Value_18
}
