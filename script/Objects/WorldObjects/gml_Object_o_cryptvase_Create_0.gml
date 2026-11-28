event_inherited();
image_index = irandom(image_number - 1);
size = "tiny";
scr_material_pottery();
particles = array_create(0);
scr_particle_init(63, random_range(5, 7), 3781);
depth = -y + 18;
can_broke = true;
destroyDustAvailable = false;
__dsDebuggerListClear(woosh_sound);
__dsDebuggerListClear(impact_sound);
HP = 1;
max_hp = HP;
inside_particles = 5743;
name = ds_list_find_value(global.inv_text, 28);
death_sound = choose(1368, 1369, 1370);

loot_script = function()
{
    var _tier = scr_globaldungeonTierGet();
    scr_weapon_loot(scr_find_weapon_params(max(_tier - 2, 1), max(_tier - 1, 1), choose("Ring", "Amulet"), "all", "aldor"), x, y, 2);
    scr_loot(choose(4513, 4515, 2320, 3443, 4500, 4503, 2774, 2689, 4310, 2663), x, y, 12);
    
    if (scr_chance_value(25, 1))
        scr_money_out(1 + irandom(_tier), x, y, 1871);
    
    scr_loot(choose(4295, 4299, 4292, 507, 2317, 507, 4296, 4300, 4321, 4329, 3243, 2286, 3233, 4327, 8741, 4330, 4457), x, y, 3);
};
