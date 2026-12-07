function scr_bounty_pouch_upgrade()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    var _ensure = asset_get_index("scr_bounty_pouch_item_ensure");
    var _can_upgrade = asset_get_index("scr_bounty_pouch_can_upgrade");
    
    if (_get_item == -1 || _ensure == -1 || _can_upgrade == -1)
        return false;
    
    var _item = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_item) || !script_execute(_can_upgrade, _item))
        return false;
    
    var _new_level = min(4, ds_map_find_value_ext(_item.data, "bp_level", 1) + 1);
    var _clear_fn = asset_get_index("scr_bounty_pouch_clear_contents");
    
    if (_clear_fn != -1)
        script_execute(_clear_fn, _item);
    
    ds_map_replace(_item.data, "bp_level", _new_level);
    ds_map_replace(_item.data, "bp_upgraded", _new_level >= 2);
    ds_map_replace(_item.data, "bp_upgrade_ready", false);
    ds_map_replace(_item.data, "bp_full_amount", 0);
    ds_map_replace(_item.data, "bp_cleared_level", _new_level);
    script_execute(_ensure, _item);
    audio_play_sound(snd_level_up, 6, 0);
    
    if (global.language == 3)
    {
        if (_new_level == 2)
            scr_actionsLogAddMessage("升级为 ~y~爆金钱袋~/~，之后生成 ~lg~更多赏金~/~");
        else if (_new_level == 3)
            scr_actionsLogAddMessage("升级为 ~y~古币钱袋~/~：击杀敌人可获得金币与古代钱币奖励");
        else
            scr_actionsLogAddMessage("升级为 ~y~随机钱袋~/~：击杀敌人可获得金币与贵重物品奖励");
    }
    else if (_new_level == 2)
    {
        scr_actionsLogAddMessage("Upgraded to ~y~Goldburst Pouch~/~: future kills now generate ~lg~more bounty~/~");
    }
    else if (_new_level == 3)
    {
        scr_actionsLogAddMessage("Upgraded to ~y~Ancient Coin Pouch~/~: kills may grant crowns and Ancient Coins");
    }
    else
    {
        scr_actionsLogAddMessage("Upgraded to ~y~Random Pouch~/~: kills may grant crowns and valuables");
    }
    
    return true;
}
