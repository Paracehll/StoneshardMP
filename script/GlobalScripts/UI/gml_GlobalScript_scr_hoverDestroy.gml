function scr_hoverDestroy(arg0, arg1 = true)
{
    with (arg0)
    {
        if (arg1)
            destroy = true;
        else
            instance_destroy();
    }
    
    return -4;
}
