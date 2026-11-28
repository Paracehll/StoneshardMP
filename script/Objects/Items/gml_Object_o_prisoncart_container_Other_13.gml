event_inherited();

if (!is_execute)
{
    with (scr_container_create(4756))
    {
        scr_inventory_add_item(choose(5251));
        scr_inventory_add_item(choose(5268));
    }
    
    is_execute = true;
}
else
{
    event_user(5);
}
