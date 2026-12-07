function scr_find_boulder(arg0 = id, arg1 = 1000)
{
    with (o_runic_boulder)
    {
        if (arg1 == 1000)
            return id;
        else if (scr_tile_distance(arg0, id) <= arg1)
            return id;
    }
    
    return -4;
}
