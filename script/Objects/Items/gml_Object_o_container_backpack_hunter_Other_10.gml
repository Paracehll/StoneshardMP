event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 148, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 149, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
var _cellsContainerTop = scr_inventory_container_create(itemsContainer, 4, 4769, 0, 0);
var _cellsContainerBottom = scr_inventory_container_create(itemsContainer, 4, 4769, 0, 91);
scr_inventory_container_cells_add(id, _cellsContainerTop, 3);
scr_inventory_container_cells_add(id, _cellsContainerBottom, 3);
