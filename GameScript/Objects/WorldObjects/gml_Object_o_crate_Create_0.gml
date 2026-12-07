event_inherited();
event_user(10);
scr_material_wood();
size = "small";
broke_part_number = 6;
image_index = scr_chance_value(5) ? 1 : 0;

if (image_index < 1)
    HP = 15;
else
    HP = 40;

name = ds_list_find_value(global.inv_text, 14);
max_hp = HP;

loot_script = function()
{
    if (0 || global.playerGridX == -4)
    {
        var result = scr_linear_chance(35, 25, 25, 10, 5);
        
        if (result == 1)
            scr_loot(choose(4162, 4167, 4174, 4188, 4190, 4172), x, y, 100);
        
        if (result == 2)
            scr_loot(choose(4458, 4456, 4446, 4445, 4452, 4451), x, y, 100);
        
        if (result == 3)
            scr_loot(choose(4548, 4549, 4552, 4553), x, y, 100);
        
        if (result == 4)
            scr_loot(choose(4424, 4421, 4426, 4423, 4425, 4422, 4713), x, y, 100);
    }
    else
    {
        var result = scr_linear_chance(50, 25, 10, 10, 5);
        
        repeat (1)
        {
            if (result == 1)
                scr_loot(choose(4482, 4450, 4508, 4509, 4319, 4320, 4501, 4313, 3033, 4910, 4321, 4329), x, y, 100);
            
            if (result == 2)
                scr_loot(choose(4167, 4162, 4190, 4174, 4188, 4172, 4185, 4181, 4179, 4183, 3821), x, y, 100);
            
            if (result == 3)
                scr_loot(choose(884, 4248, 4245, 4241, 4215, 4213, 4204, 4210, 4206, 4200), x, y, 100);
            
            if (result == 4)
                scr_loot(choose(4433, 4425, 4421, 4430, 4422, 4424, 4426, 4427, 4428, 4438, 4436, 4713), x, y, 100);
        }
    }
};
