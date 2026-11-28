event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 175, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 176, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
cellsContainerNew = scr_inventory_container_create(itemsContainer, 5, 4776);
cellsContainerOld = scr_inventory_container_create(itemsContainer, 5, 3353, 0, 147);
cellsContainerAll = scr_inventory_container_create(itemsContainer, 5, 4770, 0, 212);
scr_inventory_container_cells_add(id, cellsContainerNew, 5);
scr_inventory_container_cells_add(id, cellsContainerOld, 2);
scr_inventory_container_cells_add(id, cellsContainerAll, 5);
