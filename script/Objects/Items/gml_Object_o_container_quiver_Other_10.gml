event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 121 + button_shift, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 122 + button_shift, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
cellsContainer = scr_inventory_container_create(itemsContainer, container_size);
scr_inventory_container_cells_add(id, cellsContainer, (contentType == 5281) ? 2 : 3);
