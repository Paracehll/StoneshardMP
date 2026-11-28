event_inherited();
culling = 2;
isQuestStuff = true;
scr_set_hl();
ediss = 0;
is_ritual = false;
particles = array_create(0);
scr_particle_init(66, random_range(12, 16), 3781);
inside_particles = 5748;
HP = 125;
max_hp = HP;
depth = -y + 18;
image_speed = 0;
light = -4;

if (instance_number(object_index) > 1)
{
    scr_mp_clear_tiles(id);
    instance_destroy(id, false);
}

target = -4;
Bodypart_Damage = 0;
is_ritual = false;
name = ds_list_find_value(global.inv_text, 34);
