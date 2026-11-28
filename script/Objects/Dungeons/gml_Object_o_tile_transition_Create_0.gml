event_inherited();
scr_locationRoomEntityInitSavable(id, false);
scr_locationRoomEntityInitDestroyable(id, false);
culling = 0;
scr_barrier_fill_cells(0, 0);
alarm[2] = 10;
scr_set_hl();
image_speed = 0;
depth = 0;
alarm[0] = 1;
dX = 0;
dY = 0;
x = scr_round_cell(x) + 13;
y = scr_round_cell(y) + 13;
grid_x = x div 26;
grid_y = y div 26;
target = -4;

switch (image_angle)
{
    case 0:
        dX = 0;
        dY = -1;
        break;
    
    case 90:
        dX = -1;
        dY = 0;
        break;
    
    case 180:
        dX = 0;
        dY = 1;
        break;
    
    case 270:
        dX = 1;
        dY = 0;
        break;
}

scr_cursorInteractionSpriteDoor(2145);
