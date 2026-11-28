event_inherited();

with (o_inv_slot)
{
    if (owner.object_index != o_trade_inventory && (object_is_ancestor(object_index, o_inv_dishes) || (object_is_ancestor(object_index, o_inv_bottle_water) && charge != max_charge)))
        image_alpha = 1;
    else
        image_alpha = 0.25;
    
    can_pick = false;
}
