event_inherited();
size = "small";
image_speed = 0;
alarm[0] = 2;
ind = random(7);
scr_material_wood();
HP = 150;
max_hp = HP;
inside_particles = 5742;
particles = array_create(0);
scr_particle_init(22, random_range(8, 14), 3781);
scr_particle_init(8, random_range(2, 4), 3781);
name = ds_list_find_value(global.inv_text, 16);

if (image_index != 0)
    instance_create_depth(x, y, 0, o_fly);
