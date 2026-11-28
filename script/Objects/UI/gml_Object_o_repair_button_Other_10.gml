if (!instance_exists(o_skill_repair_item_master))
{
    if (instance_exists(o_inventory_categories_menu))
    {
        with (o_inventory_categories_menu)
        {
            categoryEvent = 1;
            event_user(0);
        }
    }
    else
    {
        with (o_inventory)
        {
            if (!active)
                event_user(1);
        }
    }
    
    with (instance_create_depth(global.guiMouseX, global.guiMouseY, 0, o_skill_repair_item_master, 
    {
        master_npc: npc
    }))
        event_user(10);
}
