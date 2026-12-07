if (charge == 0)
{
    if (object_index == o_inv_bottle)
    {
        if (i_index <= 8)
            dishes_object = 785;
        else if (i_index <= 17)
            dishes_object = 1364;
        else if (i_index <= 26)
            dishes_object = 2206;
        else
            dishes_object = 3421;
    }
    
    scr_inventory_change_item(dishes_object);
    event_inherited();
}
