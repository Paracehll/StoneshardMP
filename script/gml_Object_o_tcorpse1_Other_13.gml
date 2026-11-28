if (!is_execute)
{
    with (scr_container_create(4756))
    {
        with (scr_inventory_add_item(4993))
        {
            index = 0;
            i_index = index;
        }
        
        scr_inventory_add_item(5207);
        scr_inventory_add_item(5236);
        scr_guiContainerUpdate(guiBaseParent);
        scr_hintCreate(scr_guiScreenX(x) + (sprite_width / 2), scr_guiScreenY(y) - 10, "search", 2, -4, 0, 1, 2);
    }
    
    is_execute = true;
    scr_quest_next_target("Escape the Dungeon");
}
else
{
    event_user(5);
}
