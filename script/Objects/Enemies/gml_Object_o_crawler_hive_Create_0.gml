event_inherited();
unitAttackDiss = 1000;
blood_ext = false;
inside_particles = 3781;
burning_size = 2;
scr_param("Crawler Burrow");
__dsDebuggerListClear(weapon_impact);
__dsDebuggerListClear(emo_sound);
alert_snd = -4;
sound_animation_playing = false;
shadow_spr = 9502;
ds_list_add(lock_turn, true);
is_life = false;
kd = 1;
bCTA = 0;
CTA = 0;
placelist = [-1, 0, 0, 0];
particles = array_create(0);
scr_particle_init(44, random_range(8, 15), 3781);
culling = 2;

loot_script = function()
{
    repeat (choose(2, 3))
        scr_loot(choose(4513), x, y, 100);
    
    scr_loot(choose(4513, 4510, 4511, 4512), x, y, 100);
    scr_loot(choose(4513, 4510, 4511, 4512, 4503, 4505, 4490, 4495), x, y, 75);
    
    repeat (irandom_range(1, 2))
        scr_loot(choose(4135, 4134, 4142, 4141, 4148, 4146, 4139), x, y, 50);
    
    scr_loot(choose(2689, 2663, 4314, 3242, 3617, 5730, 1292, 4350, 1961, 3600, 3233, 4335, 4331, 4333, 4332, 3243, 4475, 4472, 4478), x, y, 75);
    var range = random_range(25, 75);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 4, choose("Ring", "Amulet")), x, y, 25))
        scr_inv_atr_set("Duration", range);
    
    range = random_range(25, 75);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 4, choose("Head", "Chest", "Legs", "Arms", "Belt")), x, y, 25))
        scr_inv_atr_set("Duration", range);
    
    if (scr_chance_value(25, 1))
        scr_money_out(irandom(25) + irandom(25), x, y, 4560);
};
