with (item_check)
{
    if (instance_exists(owner))
    {
        if (!__is_undefined(ds_map_find_value(data, "delivery_time")))
        {
            image_alpha = 0.25;
        }
        else if (owner.object_index == o_trade_inventory)
        {
            if (object_index == o_inv_gold || object_index == o_inv_moneybag_trade)
                image_alpha = 0.25;
        }
        else
        {
            image_alpha = scr_is_buying(o_trade_inventory.owner) ? 1 : 0.25;
        }
    }
}

item_check = 4769;
