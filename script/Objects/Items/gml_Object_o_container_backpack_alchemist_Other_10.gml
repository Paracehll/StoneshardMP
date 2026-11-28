event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 203, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 204, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
var _cellsContainerTop = scr_inventory_container_create(itemsContainer, 6, 5177, 0, 0);
var _cellsContainerMiddle = scr_inventory_container_create(itemsContainer, 6, 1021, 0, 54);
var _cellsContainerBottom = scr_inventory_container_create(itemsContainer, 6, 4769, 0, 118);
scr_inventory_container_cells_add(id, _cellsContainerTop, 2);
scr_inventory_container_cells_add(id, _cellsContainerMiddle, 2);
scr_inventory_container_cells_add(id, _cellsContainerBottom, 2);
