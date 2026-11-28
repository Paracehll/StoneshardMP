function scr_bounty_revamp_upgrade_progress()
{
    var _item = argument[0];
    var _level = ds_map_find_value_ext(_item.data, "bp_level", 1);
    
    if (_level >= 4)
        return "";
    
    var _amount_fn = asset_get_index("scr_bounty_pouch_get_content_amount");
    var _currency_fn = asset_get_index("scr_bounty_pouch_has_only_required_currency");
    var _amount = (_amount_fn == -1) ? 0 : script_execute(_amount_fn, _item);
    var _pure = _currency_fn != -1 && script_execute(_currency_fn, _item);
    var _ready = ds_map_find_value_ext(_item.data, "bp_upgrade_ready", false);
    var _chinese = global.language == 3;
    var _currency = (_level == 3) ? (_chinese ? "古代钱币" : "Ancient Coins") : (_chinese ? "金币" : "crowns");
    var _text = _chinese ? ("升级币种：" + _currency) : ("Upgrade currency: " + _currency);
    
    if (_amount > 0 && !_pure)
        _text += ("\n" + (_chinese ? "升级前请移出其他币种或物品" : "Remove other currencies or items before upgrading"));
    
    _text += "\n";
    
    if (_ready && _pure)
        _text += (_chinese ? "~lg~已可升级；升级会消耗袋内钱币~/~" : "~lg~Ready; upgrading consumes the currency~/~");
    else
        _text += (_chinese ? "仅用该币种装满后击杀确认；升级会消耗钱币" : "Fill with this currency, then defeat an enemy; upgrading consumes it");
    
    return _text;
}
