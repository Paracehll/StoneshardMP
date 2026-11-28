if (!ds_list_empty(list))
{
    with (ds_list_find_value(list, 0))
        event_user(15);
    
    ds_list_delete(list, 0);
    alarm[0] = delay;
}
else
{
    instance_destroy();
}
