function scr_actionsLogGetHealthType(arg0)
{
    var _type = "N/A";
    
    with (arg0)
    {
        if (object_is_ancestor(object_index, o_unit))
            _type = scr_actionsLogGetWord("health");
        else
            _type = scr_actionsLogGetWord("durability");
    }
    
    return _type;
}
