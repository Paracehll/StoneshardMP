event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 212, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 213, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
var _cellsContainerLeftTop = scr_inventory_container_create(itemsContainer, 3, 4769, 0, 0);
var _cellsContainerRightTop = scr_inventory_container_create(itemsContainer, 3, 4769, 0, 91);
var _cellsContainerLeftBottom = scr_inventory_container_create(itemsContainer, 3, 4769, 91, 0);
var _cellsContainerRightBottom = scr_inventory_container_create(itemsContainer, 3, 4769, 91, 91);
scr_inventory_container_cells_add(id, _cellsContainerLeftTop, 3);
scr_inventory_container_cells_add(id, _cellsContainerRightTop, 3);
scr_inventory_container_cells_add(id, _cellsContainerLeftBottom, 3);
scr_inventory_container_cells_add(id, _cellsContainerRightBottom, 3);
