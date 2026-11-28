event_inherited();
target = "NA";
alarm[0] = 7;
scr_material_wood();
particles = array_create(0);
scr_particle_init(22, random_range(2, 5), 3781);
depth -= 10;
name = ds_list_find_value(global.inv_text, 30);
hasCollision = false;
