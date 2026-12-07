if (!is_execute)
{
    with (owner)
        scr_noise_produce(15, grid_x, grid_y);
    
    var _owner = id;
    scr_ressurection(100, 0.5, 0.5, 15, false, false, 1, 3863);
    
    with (o_ressurection)
    {
        owner = _owner.owner;
        name = _owner.name;
        is_crit = _owner.is_crit;
        buff = 1942;
        buff_duration = 9;
    }
    
    is_execute = true;
}
