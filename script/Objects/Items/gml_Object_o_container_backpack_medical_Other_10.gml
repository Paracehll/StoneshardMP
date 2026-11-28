event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 175, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 176, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
var _cellsContainerTop = scr_inventory_container_create(itemsContainer, 5, 5179, 0, 0);
var _cellsContainerLeft = scr_inventory_container_create(itemsContainer, 2, 4769, 0, 91);
var _cellsContainerRight = scr_inventory_container_create(itemsContainer, 2, 4769, 81, 91);
scr_inventory_container_cells_add(id, _cellsContainerTop, 3);
scr_inventory_container_cells_add(id, _cellsContainerLeft, 2);
scr_inventory_container_cells_add(id, _cellsContainerRight, 2);
