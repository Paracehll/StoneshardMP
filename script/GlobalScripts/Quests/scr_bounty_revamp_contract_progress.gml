function scr_bounty_revamp_contract_progress()
{
    var _contract = argument[0];
    var _points = clamp(ds_map_find_value_ext(_contract.data, "bounty_shop_points", 0), 0, 10000);
    var _targets = [500, 1500, 3000, 5000, 7000, 8500, 10000];
    var _text = (global.language == 3) ? "~lg~声望已达最高~/~" : "~lg~Maximum standing reached~/~";
    
    for (var _i = 0; _i < array_length(_targets); _i++)
    {
        if (_points < _targets[_i])
        {
            var _remaining = ceil(_targets[_i] - _points);
            _text = (global.language == 3) ? ("下一档声望：还需 " + string(_remaining) + " 点（目标 " + string(_targets[_i]) + "）") : ("Next standing: " + string(_remaining) + " points to " + string(_targets[_i]));
            break;
        }
    }
    
    _text += "\n";
    
    if (!ds_map_find_value_ext(_contract.data, "bounty_shop_first_stock_generated", false))
        return _text + ((global.language == 3) ? "~y~首批商品待开启~/~" : "~y~First stock ready to open~/~");
    
    var _timestamp = ds_map_find_value_ext(_contract.data, "bounty_shop_restock_timestamp", scr_timeGetTimestamp());
    var _hours = max(0, _contract.Restock_Time - scr_timeGetPassed(_timestamp, 2));
    
    if (_hours <= 0)
        return _text + ((global.language == 3) ? "~y~再次打开商店即可补货~/~" : "~y~Reopen the shop to restock~/~");
    
    return _text + ((global.language == 3) ? ("~y~补货剩余~/~：" + string(ceil(_hours)) + " 小时") : ("~y~Restock in~/~: " + string(ceil(_hours)) + " hours"));
}
