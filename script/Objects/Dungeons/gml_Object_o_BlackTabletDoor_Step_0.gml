grid_x = x div 26;
grid_y = y div 26;

if (image_index > 27)
{
    with (o_churchbglayer)
        is_execute = true;
    
    blackTabletDoorClear();
}
