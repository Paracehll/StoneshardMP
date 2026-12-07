empty = false;
gml_Script_scr_bounty_pouch_ensure_consum_data();
idName = "BountyMoneybag";
contentType = asset_get_index("o_inv_gold_parent");
base_price = 8888;
price = base_price;

if (global.language == 3)
{
    name = "赏金钱袋";
    mid_text = "击杀敌人时自动生成 ~y~赏金~/~";
    desc = "只要随身携带，击杀敌人时便会自动生成赏金，且会根据敌人的强度生成不同金额。";
    ds_map_replace(data, "Name", "赏金钱袋");
}
else
{
    name = "Bounty Pouch";
    mid_text = "Automatically generates ~y~bounty~/~ from slain enemies";
    desc = "While carried, it automatically generates bounty from slain enemies, with the amount scaling to the enemy's strength.";
    ds_map_replace(data, "Name", "Bounty Pouch");
}

ds_map_replace(data, "idName", "BountyMoneybag");
ds_map_replace(data, "Colour", make_colour_rgb(229, 193, 85));
gml_Script_scr_bounty_pouch_item_ensure(id);

if (!is_new)
{
    identified = ds_map_find_value(data, "identified");
    i_index_shift = ds_map_find_value_ext(data, "index_shift", 0);
}

i_index = image_index;
event_user(1);
