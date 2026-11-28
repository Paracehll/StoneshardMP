event_inherited();
inv_object = asset_get_index("o_inv_bounty_cache");
var _cache_ensure = asset_get_index("scr_bounty_cache_item_ensure");

if (_cache_ensure != -1)
    script_execute(_cache_ensure, id);
