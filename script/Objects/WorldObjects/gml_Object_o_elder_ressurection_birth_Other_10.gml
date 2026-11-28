if (!is_execute)
{
    var _owner = id;
    scr_ressurection(100, 0.33, 1, 6);
    
    with (o_ressurection)
    {
        owner = _owner.owner;
        name = _owner.name;
        is_crit = _owner.is_crit;
    }
    
    is_execute = true;
}
