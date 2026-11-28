event_inherited();
scr_inventory_container_cells_clear(id, cellsContainer);
scr_inventory_container_cells_add(id, cellsContainer, cellsRowHeight, true);

if (stashList != -4)
{
    scr_loadContainerContent(stashList, object_index, -4, id, false, false);
    
    with (o_trade_inventory)
        event_user(2);
}

with (scrollbar)
    reset = true;

scr_guiContainerRebuild(guiBaseParent);
