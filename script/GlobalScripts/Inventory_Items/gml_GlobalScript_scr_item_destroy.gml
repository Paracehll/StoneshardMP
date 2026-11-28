function scr_item_destroy(arg0 = id, arg1 = true)
{
    with (arg0)
    {
        if (arg1)
            event_user(12);
        
        instance_destroy();
    }
}
