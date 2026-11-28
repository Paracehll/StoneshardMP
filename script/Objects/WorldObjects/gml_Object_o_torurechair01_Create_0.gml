event_inherited();
size = "medium";
depth = -y + 18;
image_speed = 0;

if (collision_circle(x, y, 10, o_stuff, 0, 1))
    instance_destroy();

scr_particle_init(60, random_range(4, 6), 3781);
scr_particle_init(22, random_range(3, 5), 3781);
scr_material_wood();
HP = 50;
max_hp = HP;
name = ds_list_find_value(global.inv_text, 41);
