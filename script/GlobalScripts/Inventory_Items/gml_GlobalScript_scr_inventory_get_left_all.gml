function scr_inventory_get_left_all()
{
    var _inventoriesArray = [];
    
    with (o_trade_inventory)
    {
        if (!guiDestroyed)
            array_push(_inventoriesArray, id);
    }
    
    with (o_stash_inventory_left)
    {
        if (!guiDestroyed)
            array_push(_inventoriesArray, id);
    }
    
    with (o_craftingMenu)
    {
        if (!guiDestroyed)
            array_push(_inventoriesArray, id);
    }
    
    with (o_container)
    {
        if (!guiDestroyed)
            array_push(_inventoriesArray, id);
    }
    
    with (o_container_inventory)
    {
        if (!guiDestroyed)
        {
            if (inventory_background_id == -4)
                array_push(_inventoriesArray, id);
        }
    }
    
    return scr_instancesArraySortDepth(_inventoriesArray, true);
}
