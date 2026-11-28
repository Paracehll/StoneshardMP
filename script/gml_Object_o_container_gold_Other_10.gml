event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 175, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 176, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
cellsContainer = scr_inventory_container_create(itemsContainer, parent.cells_x_size);
scr_inventory_container_cells_add(id, cellsContainer, parent.cells_y_size);
