event_inherited();
inv_object = asset_get_index("o_inv_bounty_moneybag");
number = 0;

if (global.language == 3)
    name = "赏金钱袋";
else
    name = "Bounty Pouch";

if (variable_instance_exists(id, "data") && is_numeric(data) && ds_exists(data, ds_type_map))
    ds_map_replace(data, "Name", name);
