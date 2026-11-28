function scr_tl_hover_open(arg0)
{
    var item = arg0;
    
    if (!instance_exists(item))
        return false;
    
    var open = false;
    
    with (o_hoverRender)
    {
        if (owner == item && !destroy)
            open = true;
    }
    
    return open;
}
