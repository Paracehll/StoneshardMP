var _bp_ensure_data = asset_get_index("scr_bounty_pouch_ensure_consum_data");

if (_bp_ensure_data != -1)
    script_execute(_bp_ensure_data);

event_inherited();

if (global.language == 3)
    name = "随机寻宝背包图纸";
else
    name = "Random Treasure Backpack Schematic";

ds_map_replace(data, "Name", name);
