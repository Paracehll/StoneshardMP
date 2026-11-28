event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 94, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 95, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
var _cellsContainerLeftTop = scr_inventory_container_create(itemsContainer, 2, 4770, 0, 0);
scr_inventory_container_cells_add(id, _cellsContainerLeftTop, 2);
