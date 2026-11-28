event_inherited();
depth = -y + 8;
image_speed = 0;

if (collision_point(x, y, object_index, 0, 1))
    instance_destroy();

in_grid = false;
scr_particle_init(22, random_range(3, 4), 3781);
draw_x = 0;
draw_y = 0;
name = ds_list_find_value(global.inv_text, 10);
scr_set_hl();
loot_script_key = "catacombsMedishelf";

if (0 || global.playerGridX == -4)
    loot_script = scr_loot_torturetools_p;
