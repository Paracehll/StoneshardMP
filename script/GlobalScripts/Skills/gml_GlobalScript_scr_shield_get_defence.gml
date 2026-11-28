function scr_shield_get_defence(arg0 = "DEF")
{
    var _defence = 1;
    
    if (is_player())
    {
        with (o_inv_left_hand)
        {
            if (children > 0)
            {
                with (children)
                {
                    if (type == "shield")
                        _defence = ds_map_find_value_ext(data, arg0, 1);
                }
            }
        }
        
        with (o_inv_right_hand)
        {
            if (children > 0)
            {
                with (children)
                {
                    if (type == "shield")
                        _defence = ds_map_find_value_ext(data, arg0, 1);
                }
            }
        }
    }
    
    return _defence;
}
