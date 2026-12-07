event_inherited();
scr_material_wood();
particles = array_create(0);
scr_particle_init(22, random_range(3, 5), 3781);
scr_particle_init(25, random_range(1, 3), 3781);
inside_particles = 5742;
size = "small";
HP = 125;
max_hp = HP;
name = ds_list_find_value(global.inv_text, 9);
depth = -y + 18;
image_speed = 0;
bookID = -4;
alarm[10] = 10;

if (scr_is_in_dungeon())
    instance_create_depth(x, y - 15, 0, scr_contract_exists("catacombs_Posters") ? o_loot_markerContractPoster : o_loot_markerTreatiseBookPedestal);
