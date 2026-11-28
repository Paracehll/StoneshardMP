event_inherited();
culling = 2;
KD = 0;

if (ds_grid_get_ext(o_controller.wallgrid, x div 26, y div 26))
    instance_destroy();

image_alpha = 1;
depth = -y + 60;
image_speed = random_range(0.9, 1.1);
