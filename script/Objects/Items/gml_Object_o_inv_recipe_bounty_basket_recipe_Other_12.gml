gml_Script_scr_bounty_pouch_ensure_consum_data();
event_inherited();
idName = "recipe_bounty_basket_recipe";

if (global.language == 3)
    name = "随机寻宝背包图纸";
else
    name = "Random Treasure Backpack Schematic";

ds_map_replace(data, "idName", idName);
ds_map_replace(data, "Name", name);
