function scr_bounty_shop_update_special_price()
{
    var _item = argument[0];
    
    if (!instance_exists(_item))
        return false;
    
    var _is_bill = _item.object_index == o_inv_exchange_bill;
    var _is_cache = _item.object_index == asset_get_index("o_inv_bounty_cache");
    
    if (!_is_bill && !_is_cache)
        return false;
    
    var _shop_open = gml_Script_scr_bounty_shop_is_open();
    var _trade = instance_find(o_trade_inventory, 0);
    var _buying = _shop_open && _item.owner == _trade;
    
    if (_is_bill)
    {
        _item.price = _buying ? math_round(_item.stack * 1.03) : 0;
        return true;
    }
    
    var _price = _item.base_price;
    
    if (_shop_open)
    {
        var _contract = _trade.owner;
        var _multiplier = _buying ? _contract.bounty_shop_buy_multiplier : _contract.bounty_shop_sell_multiplier;
        _price = max(1, math_round(_item.base_price * _multiplier));
    }
    
    _item.price = _price;
    return true;
}
