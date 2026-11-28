event_inherited();
set_image_xscale = image_xscale;

if (set_image_xscale == 1)
    array_push(placelist, 2, 0);
else
    array_push(placelist, -2, 0);

scr_enemy_poly_cell_fill();
