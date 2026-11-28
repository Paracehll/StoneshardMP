event_inherited();
size = "small";
scr_material_wood();
broke_part_number = 6;
name = ds_list_find_value(global.inv_text, 33);
particles = array_create(0);
scr_particle_init(22, random_range(5, 10), 3781);
HP = 50;
max_hp = HP;
event_user(0);

loot_script = function()
{
    scr_loot(4510, x, y, 25);
    scr_loot(4511, x, y, 25);
    scr_loot(4512, x, y, 25);
    
    repeat (random_range(2, 4))
        scr_loot(4513, x, y, 25);
    
    scr_loot(4450, x, y, 5);
    scr_loot(choose(4331, 4335), x, y, 1);
    scr_loot(4330, x, y, 3.5);
};
