white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
event_inherited();
size = "small";
HP = 15;
grid_x = x / 26;
grid_y = y / 26;
max_hp = HP;
broke_part_number = 6;
image_speed = 0;
image_index = 0;
temp = 1;
name = ds_list_find_value(global.inv_text, 29);
scr_particle_init(22, random_range(2, 5), 5769);
scr_particle_init(52, random_range(1, 3), 5769);
scr_material_wood();

loot_script = function()
{
    if (0 || global.playerGridX == -4)
    {
        repeat (1)
        {
            var result = scr_linear_chance(50, 50);
            
            if (result == 1)
                scr_loot(choose(52, 3279, 3359, 4167, 4162, 4190, 4174, 4188, 4172, 4185, 4179, 4183), x, y, 100);
        }
    }
    else
    {
        repeat (1)
        {
            var result = scr_linear_chance(50, 25, 10, 10, 5);
            
            repeat (1)
            {
                if (result == 1)
                    scr_loot(choose(4482, 4450, 4508, 4509, 4319, 4320, 4501), x, y, 100);
            }
            
            if (result == 2)
                scr_loot(choose(4167, 4162, 4190, 4174, 4188, 4172, 4185, 4181, 4179, 4183), x, y, 100);
            
            if (result == 3)
                scr_loot(choose(884, 4248, 4245, 4241, 4215, 4213, 4204, 4210, 4206, 4200), x, y, 100);
            
            if (result == 4)
                scr_loot(choose(4433, 4425, 4421, 4430, 4422, 4424, 4426, 4427, 4428, 4438, 4436), x, y, 100);
        }
    }
};
