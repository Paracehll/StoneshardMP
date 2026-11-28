sprite_index = choose(s_shelfs, s_shelfs_2, s_shelfs_3);
event_inherited();
depth = -y + 15;
image_speed = 0;
scr_set_hl();

if (collision_circle(x, y, 20, o_stuff, 0, 1))
    instance_destroy();

scr_particle_init(22, random_range(6, 8), 3781);
scr_particle_init(60, random_range(2, 5), 3781);
in_grid = true;
placelist = [0, 0, 1, 0];
placelist_offset = [-10, 0];
is_placelist_last_force = true;
HP = 65;
max_hp = HP;
name = ds_list_find_value(global.inv_text, 10);
loot_script_key = "catacombsShelf";

if (0 || global.playerGridX == -4)
    loot_script = scr_loot_dungeonshelf_p;
