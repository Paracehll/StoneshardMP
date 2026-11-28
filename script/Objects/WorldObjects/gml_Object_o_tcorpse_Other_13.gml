if (!is_execute)
{
    with (scr_container_create(4756))
        scr_inventory_add_weapon("Peasant Sash", UnknownEnum.Value_1);
    
    is_execute = true;
}
else
{
    event_user(5);
}

enum UnknownEnum
{
    Value_1 = 1
}
