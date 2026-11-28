event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 202, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 203, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
var _cellsContainerLeft = scr_inventory_container_create(itemsContainer, 1, 4769, 0, 27);
var _cellsContainerCenter = scr_inventory_container_create(itemsContainer, 2, 3609, 41, 0);
var _cellsContainerRight = scr_inventory_container_create(itemsContainer, 2, 5226, 108, 27);
var _cellsContainerBottom = scr_inventory_container_create(itemsContainer, 6, 4769, 0, 118);
scr_inventory_container_cells_add(id, _cellsContainerLeft, 3);
scr_inventory_container_cells_add(id, _cellsContainerCenter, 4);
scr_inventory_container_cells_add(id, _cellsContainerRight, 3);
scr_inventory_container_cells_add(id, _cellsContainerBottom, 2);
