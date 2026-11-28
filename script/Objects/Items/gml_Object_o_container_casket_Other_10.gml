event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 175, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 176, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);

for (var _i = 0; _i < 3; _i++)
{
    for (var _j = 0; _j < 4; _j++)
    {
        var _cellsContainer = scr_inventory_container_create(itemsContainer, 1, 4769, _j * 36, _i * 36);
        scr_inventory_container_cells_add(id, _cellsContainer, 1);
    }
}
