event_inherited();
image_index = random(image_number);
image_speed = 0;

if (collision_circle(x, y, 26, o_church_toilet, 0, 1))
    instance_destroy();

scr_material_wood();
HP = 25;
max_hp = HP;
name = ds_list_find_value(global.inv_text, 17);
