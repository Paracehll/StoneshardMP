event_inherited();

if (charge <= 0)
{
    var _x = xx;
    var _y = yy;
    
    with (scr_inventory_add_item(5183, owner))
    {
        i_index = 1;
        ds_map_replace(data, "i_index", i_index);
        xx = _x;
        yy = _y;
        x = _x;
        y = _y;
    }
}
