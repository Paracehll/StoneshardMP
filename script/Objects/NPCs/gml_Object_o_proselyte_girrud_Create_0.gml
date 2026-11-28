scr_enemy_choose_sprite([194, 130]);
event_inherited();
isIdleAnimation = true;
image_speed = 1;
scr_param("Proselyte Girrud");
shadow_spr = 9849;
shadow_spr_shift = [0, 0];
scr_create_skill_map("Tongue_Push");
scr_create_skill_map("Tongue_Pull");
scr_create_skill_map("Tongue_Leech");
scr_create_skill_map("Vampiric_Blood");
alert_snd = 2236;
emo_death_sound = 532;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 1849, 269, 2230, 642);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(2, 3, choose("Ring", "Amulet")), x, y, 6);
};
