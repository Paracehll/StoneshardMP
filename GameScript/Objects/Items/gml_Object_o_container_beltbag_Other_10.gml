event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 229, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 230, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
var _cellsContainerTop = scr_inventory_container_create(itemsContainer, 7, 4776, 0, 0);
var _cellsContainerBottom = scr_inventory_container_create(itemsContainer, 7, 3666, 0, 143);
scr_inventory_container_cells_add(id, _cellsContainerTop, 5);
scr_inventory_container_cells_add(id, _cellsContainerBottom, 1);
