function scr_bounty_basket_get_drop_chance()
{
    var _shop_obj = asset_get_index("o_inv_bounty_shop_contract");
    var _ensure = asset_get_index("scr_bounty_shop_item_ensure");
    var _points = 0;
    
    if (_shop_obj != -1 && _ensure != -1)
    {
        with (o_inv_slot)
        {
            if (object_index == _shop_obj && variable_instance_exists(id, "owner") && instance_exists(owner) && owner.object_index == o_inventory && variable_instance_exists(id, "slotDestroyed") && !slotDestroyed && script_execute(_ensure, id))
            {
                _points = ds_map_find_value_ext(data, "bounty_shop_points", 0);
                break;
            }
        }
    }
    
    return gml_Script_scr_bounty_get_chance(0.06 + ((clamp(_points, 0, 10000) / 10000) * 0.36));
}
