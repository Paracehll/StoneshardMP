event_inherited();
inv_object = asset_get_index("o_inv_bounty_basket");

if (variable_instance_exists(id, "data") && ds_exists(data, ds_type_map))
{
    var _bp_ensure = asset_get_index("scr_bounty_pouch_item_ensure");
    
    if (_bp_ensure != -1)
        script_execute(_bp_ensure, id);
}
