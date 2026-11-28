event_inherited();
depth = -y + 16;
unitAttackDiss = 1000;
blood_ext = false;
inside_particles = 3781;
burning_size = 2;
scr_param("Buzzer Hive");
scr_create_skill_passive(6622);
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
placelist = [-1, 0, 0, 0, 1, 0];
inside_particles = 5758;
culling = 2;
bCTA = 0;
CTA = 0;

loot_script = function()
{
    scr_loot(4463, x, y, 100);
};
