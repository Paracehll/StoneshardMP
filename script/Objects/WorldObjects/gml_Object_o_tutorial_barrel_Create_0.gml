white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
event_inherited();
scr_material_wood();
grid_x = x / 26;
grid_y = y / 26;
HP = 6;
max_hp = HP;
broke_part_number = 6;
is_execute = false;
image_speed = 0;
image_index = 0;
particles = array_create(0);
scr_particle_init(22, random_range(2, 5), 5769);
scr_particle_init(52, random_range(1, 3), 5769);
temp = 1;
name = ds_list_find_value(global.inv_text, 29);

loot_script = function()
{
    var result = scr_linear_chance(80, 20);
    
    if (result == 1)
        scr_loot(choose(4156, 4167, 4162, 4190, 4174, 4188, 4172, 4185, 4220, 4222, 4179, 4183), x, y, 100);
};
