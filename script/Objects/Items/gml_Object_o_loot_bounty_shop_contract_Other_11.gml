event_inherited();
inv_object = asset_get_index("o_inv_bounty_shop_contract");
var _shop_ensure = asset_get_index("scr_bounty_shop_item_ensure");

if (_shop_ensure != -1)
    script_execute(_shop_ensure, id);
