event_inherited();
size = "medium";
scr_material_wood();
broke_part_number = 6;
HP = 30;
image_index = 0;

if (scr_chance_value(5))
    image_index = 1;

name = ds_list_find_value(global.inv_text, 14);
max_hp = HP;
placelist_offset = [-5, 0];

loot_script = function()
{
    var _fragments = choose(7959, 307, 3443, 5353, 2320, 2864);
    var _food = choose(4174, 4188, 4172, 4179, 4183, 3307, 4185, 4168, 3821);
    var _materials = choose(4501, 4313, 4508, 4482, 4319, 4317, 4320, 4509, 4450, 4479, 3033, 4910, 4321, 4329);
    var _junk = choose(4497, 4498, 3094, 4486, 4500, 4505, 4492, 4489, 3094, 4493, 4495);
    var _alco = choose(4129, 4118, 4122, 4130, 4126);
    var _meds = choose(4451, 4452, 4447, 4446, 4458, 4445);
    
    repeat (1 + scr_chance_value(50))
    {
        var result = scr_linear_chance(50, 10, 10, 10, 10, 5, 5);
        
        if (result == 1)
            scr_loot(_fragments, x, y, 100);
        
        if (result == 2)
            scr_loot(_food, x, y, 100);
        
        if (result == 3)
            scr_loot(_materials, x, y, 100);
        
        if (result == 4)
            scr_loot(_junk, x, y, 100);
        
        if (result == 5)
            scr_loot(_alco, x, y, 100);
        
        if (result == 6)
        {
            scr_loot(_meds, x, y, 100);
        }
        else
        {
        }
    }
};
