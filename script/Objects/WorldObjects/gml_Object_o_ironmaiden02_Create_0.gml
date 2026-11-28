event_inherited();
scr_material_metal();
particles = array_create(0);
scr_particle_init(58, random_range(8, 12), 3781);
HP = 200;
max_hp = HP;
depth = -y + 18;
image_speed = 0;
name = ds_list_find_value(global.inv_text, 37);
