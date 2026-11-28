event_inherited();

with (o_inventory)
{
    image_index = 0;
    closeLeftMenu = false;
    event_user(15);
    closeLeftMenu = true;
}

with (o_stash_inventory_right)
{
    closeLeftMenu = false;
    event_user(15);
    closeLeftMenu = true;
}

with (o_modificatorsMenu)
{
    cookingMenuActive = false;
    event_user(1);
}

instance_destroy(blockGUI);
instance_destroy(inventoryCategories);
scr_escapeButtonListRemove();
