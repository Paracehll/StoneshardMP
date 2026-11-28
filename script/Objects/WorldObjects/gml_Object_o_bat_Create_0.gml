event_inherited();
scr_param("Bat Flock", true, "Bat Flock");
Body_Parts_Exist = false;
is_flying = true;
__dsDebuggerListClear(emo_sound);
__dsDebuggerListClear(weapon_impact);
animation_state = "aIdle";
emo_death_sound = choose(1400, 1401, 1402);
ds_list_add(emo_sound, 1558, 1559, 1560, 1561);
alert_snd = choose(1868, 1869, 1870, 1871);
scr_create_skill_passive(400);
isIdleAnimation = true;
image_speed = 1;
corpse_sprite = 8794;
is_can_patrol = false;
blood_spr = 9502;
interruption_voice_tag = "interruptionBats";
is_life = false;
ds_list_add(sound_animation_list, 403);
can_drop_loot = true;

loot_script = function()
{
    scr_loot(1040, x, y, 100);
};
