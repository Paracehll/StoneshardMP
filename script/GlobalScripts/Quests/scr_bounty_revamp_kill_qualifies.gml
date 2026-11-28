function scr_bounty_revamp_kill_qualifies()
{
    if (!argument[1])
        return true;
    
    var _contract = argument[0];
    
    if (!instance_exists(_contract))
        return false;
    
    var _window = floor(scr_timeGetTimestamp() / 60);
    
    if (ds_map_find_value_ext(_contract.data, "bounty_shop_summon_window", -1) == _window)
    {
        if (ds_map_find_value_ext(_contract.data, "bounty_shop_summon_warn_window", -1) != _window)
        {
            ds_map_set(_contract.data, "bounty_shop_summon_warn_window", _window);
            scr_actionsLogAddMessage((global.language == 3) ? "~y~赏金商会：~/~本轮其余召唤类敌人不再提供赏金奖励或委托进度" : "~y~Bounty Guild:~/~ further summoned enemies in this window grant no bounty or progress");
        }
        
        return false;
    }
    
    ds_map_set(_contract.data, "bounty_shop_summon_window", _window);
    ds_map_set(_contract.data, "bounty_shop_summon_warn_window", -1);
    return true;
}
