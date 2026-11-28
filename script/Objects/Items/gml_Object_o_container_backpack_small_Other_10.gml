event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 121, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 122, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
var _cellsContainerTop = scr_inventory_container_create(itemsContainer, 3, 4769, 0, 0);
scr_inventory_container_cells_add(id, _cellsContainerTop, 4);
