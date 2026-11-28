if (instance_exists(o_invisible_skill))
    exit;

if (!scr_is_cutscene())
{
    if (instance_exists(o_craftingMenu))
    {
        if (instance_exists(o_stash_inventory_right))
        {
            with (o_stash_inventory_right)
                event_user(0);
        }
        else
        {
            with (o_inventory)
                event_user(0);
        }
    }
    else
    {
        scr_create_craft_menu();
    }
}
