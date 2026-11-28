event_inherited();
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 1, 121 + button_shift, 3);

with (closeButton)
    drawHover = true;

getbutton = scr_adaptiveTakeAllButtonCreate(id, depth - 1, 122 + button_shift, 27);

with (getbutton)
    owner = other.id;

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);

for (var _y = 0; _y < 2; _y++)
{
    for (var _x = 0; _x < container_size; _x++)
    {
        var _cellsContainer = scr_inventory_container_create(itemsContainer, 1, 3192, _x * 27, _y * 60);
        scr_inventory_container_cells_add(id, _cellsContainer, 2);
    }
}
