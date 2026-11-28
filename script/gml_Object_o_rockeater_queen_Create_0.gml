event_inherited();
unitAttackDiss = 1000;
blood_ext = false;
inside_particles = 3781;
burning_size = 2;
ai_is_on = true;
scr_param("Rock Eater Queen");
scr_create_skill_map("Summon_the_Hive");
scr_create_skill_map("Motherly_Blessing");
scr_create_skill_map("Regurgitate");
scr_create_skill_passive(8167);
ds_list_add(lock_turn, true);
__dsDebuggerListClear(weapon_impact);
__dsDebuggerListClear(emo_sound);
image_speed = 1;
isIdleAnimation = true;
ds_list_add(sound_animation_list, 398);
alert_snd = 625;
emo_death_sound = 172;

loot_script = function()
{
    repeat (irandom_range(2, 3))
        scr_loot(9055, x, y, 50);
    
    repeat (irandom_range(4, 6))
        scr_loot(2114, x, y, 100);
};

sound_animation_playing = false;
shadow_spr = 9502;
ds_list_add(lock_turn, true);
ds_list_add(lock_attack, true);
is_life = false;
kd = 1;
corpse_image_index = 1;
corpse_sprite = sprite_index;
placelist = [-1, 0, 0, 0, 1, 0];
inside_particles = 3781;
culling = 2;
bCTA = 0;
CTA = 0;
is_poly_cell = true;
depth_add = 10;
set_image_xscale = 1;
