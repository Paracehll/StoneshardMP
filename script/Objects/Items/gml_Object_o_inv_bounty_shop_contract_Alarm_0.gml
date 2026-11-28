event_inherited();
var _shop_runtime = asset_get_index("scr_bounty_shop_runtime_init");

if (_shop_runtime != -1)
    script_execute(_shop_runtime, id);

var _shop_ensure = asset_get_index("scr_bounty_shop_item_ensure");

if (_shop_ensure != -1)
    script_execute(_shop_ensure, id);
