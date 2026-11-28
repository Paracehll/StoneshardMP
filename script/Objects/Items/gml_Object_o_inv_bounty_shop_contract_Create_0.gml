event_inherited();
gml_Script_scr_bounty_pouch_ensure_consum_data();
scr_consum_atr("bounty_shop_contract");
idName = "bounty_shop_contract";
base_price = 0;
price = 0;
can_stack = false;
stack_limit = 1;
ds_map_set(data, "idName", idName);
var _shop_runtime = asset_get_index("scr_bounty_shop_runtime_init");

if (_shop_runtime != -1)
    script_execute(_shop_runtime, id);

var _shop_ensure = asset_get_index("scr_bounty_shop_item_ensure");

if (_shop_ensure != -1)
    script_execute(_shop_ensure, id);
