event_inherited();
gml_Script_scr_bounty_pouch_ensure_consum_data();
scr_consum_atr("bounty_cache");
idName = "bounty_cache";
can_stack = false;
stack_limit = 1;
charge = 0;
delete_after_use = false;
can_equip = false;
image_speed = 0;
ds_map_set(data, "idName", idName);
var _cache_ensure = asset_get_index("scr_bounty_cache_item_ensure");

if (_cache_ensure != -1)
    script_execute(_cache_ensure, id);
