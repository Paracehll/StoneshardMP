function scr_choose_door_key(arg0 = -4)
{
    var _can_open = false;
    var _name = "";
    var _consume_id = -4;
    var _key_object = -4;
    
    switch (room)
    {
        case r_OrderPrisonInside:
            _key_object = 9619;
            break;
        
        case r_Osbrookmill:
            _key_object = 3223;
            break;
        
        case r_p_tutorial:
            _key_object = 1671;
            break;
        
        case r_RoadsideCemetery_Chapel_floor2:
            _key_object = 5781;
            break;
        
        default:
            _key_object = 5237;
            break;
    }
    
    if (_key_object == 5237 && global.floor_counter > 0)
    {
        if (scr_contract_exists("bastion_StolenGoods"))
            _key_object = 2925;
        else
            _key_object = 8740;
    }
    
    if (arg0 == -4 || _key_object == arg0)
    {
        with (_key_object)
        {
            _can_open = true;
            _name = scr_id_get_name(id);
            _consume_id = id;
            break;
        }
    }
    
    return [_can_open, _name, _consume_id];
}
