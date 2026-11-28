function scr_bs_flush()
{
    if (!instance_exists(o_bestiary))
        return false;
    
    var done = false;
    
    with (o_bestiary)
        done = scr_bs_write();
    
    return done;
}
