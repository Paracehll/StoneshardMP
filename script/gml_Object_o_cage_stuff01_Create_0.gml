event_inherited();
HP = 100;
particles = array_create(0);
scr_particle_init(61, random_range(4, 6), 3781);
name = ds_list_find_value(global.inv_text, 40);
scr_material_metal();
depth = -y - 5;
