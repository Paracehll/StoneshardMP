event_inherited();
HP = 25;
scr_material_wood();
image_speed = 0;

if (collision_point(x, y, object_index, 0, 1))
    instance_destroy();

name = ds_list_find_value(global.inv_text, 42);
