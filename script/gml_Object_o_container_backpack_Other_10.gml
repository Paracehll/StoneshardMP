event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 229, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 230, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
var _cellsContainerMiddle = scr_inventory_container_create(itemsContainer, 7, 4769, 0, 0);
scr_inventory_container_cells_add(id, _cellsContainerMiddle, 5);
