function scr_stateIndicatorCreate(arg0, arg1)
{
    var _indicator = -4;
    
    if (object_is_ancestor(arg0, o_unit_state_indicator))
    {
        _indicator = instance_create_depth(-999999, -999999, -11020, arg0, 
        {
            owner: arg1
        });
    }
    
    return _indicator;
}
