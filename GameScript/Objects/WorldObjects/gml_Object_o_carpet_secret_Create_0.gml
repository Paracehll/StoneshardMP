event_inherited();
depth = -1;
image_speed = 0;
grid_x = x div 26;
grid_y = y div 26;
scr_set_hl(10686);

if (scr_globaltile_get("secretFinded"))
    image_index = 1;
else
    image_index = 0;

in_grid = false;
interract_event = 0;
placelist = [0, 0];
can_broke = false;
