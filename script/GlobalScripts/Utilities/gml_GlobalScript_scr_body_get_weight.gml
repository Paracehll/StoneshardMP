function scr_body_get_weight()
{
    var _slot_weight = "";
    
    with (o_inv_armor)
    {
        with (children)
        {
            if (equipped)
                _slot_weight = Weight;
        }
    }
    
    return _slot_weight;
}
