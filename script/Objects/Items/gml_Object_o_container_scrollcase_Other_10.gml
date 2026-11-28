event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 249, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 250, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
var _cellsContainer = scr_inventory_container_create(itemsContainer, 8, 5220, -3, -1);
scr_inventory_container_cells_add(id, _cellsContainer, 2);
