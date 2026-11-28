function scr_actionsLogTargetUnit(arg0)
{
    var _unit = false;
    
    with (arg0)
        _unit = object_is_ancestor(object_index, o_unit);
    
    return _unit;
}
