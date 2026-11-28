event_inherited();
unitAttackDiss = 1000;
blood_ext = false;
inside_particles = 3781;
burning_size = 2;
scr_param("Harpy Nest");
__dsDebuggerListClear(weapon_impact);
__dsDebuggerListClear(emo_sound);
alert_snd = -4;
sound_animation_playing = false;
shadow_spr = 9502;
ds_list_add(lock_turn, true);
is_life = false;
kd = 1;
corpse_image_index = 1;
corpse_sprite = sprite_index;
placelist = [-1, 0, 0, 0];
inside_particles = 5758;
culling = 2;
bCTA = 0;
CTA = 0;
is_destroy_collision_clear = false;

loot_script = function()
{
    if (scr_chance_value(100, 1))
    {
        repeat (choose(2, 3))
            scr_loot(choose(4513), x, y, 100);
    }
    
    scr_loot(choose(4513, 4510, 4511, 4512, 4503, 4479), x, y, 100);
    
    repeat (irandom_range(1, 2))
        scr_loot(7337, x, y, 100);
    
    repeat (irandom_range(1, 2))
        scr_loot(choose(4513, 4510, 4511, 4512), x, y, 75);
    
    repeat (irandom_range(1, 3))
        scr_loot(choose(4135, 4134, 4142, 4141, 4148, 4146, 4139), x, y, 25);
    
    scr_loot(choose(4330, 4329, 4321, 4327, 4313, 4477, 4314, 4289, 4290, 4267, 4284, 41, 4271, 4272), x, y, 100);
    scr_loot(choose(4330, 4329, 4321, 4327, 4313, 4477, 4314, 4289, 4290, 4267, 4284, 41, 4271, 4272), x, y, 100);
    var range = random_range(33, 75);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 4, choose("Ring", "Amulet")), x, y, 50))
        scr_inv_atr_set("Duration", range);
    
    if (scr_chance_value(33, 1))
        scr_money_out(choose(0, 5) + irandom(15), x, y, 1871);
    
    if (scr_chance_value(66, 1))
        scr_money_out(choose(0, 10) + irandom(50), x, y, 4560);
};
