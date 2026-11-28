event_inherited();
scr_param("Proselyte Leechlord");
isIdleAnimation = true;
image_speed = 1;
critDeathAnimationFraction = "";
shadow_spr = 1982;
shadow_spr_shift = [-1, 3];
resonanceSprite = 15020;
netSize = "high";
netOffset = [0, -4];
netWaterDeepOffset = [0, 0];
netWaterDeepDrawLimit = undefined;
depth_add = 8;
alert_snd = 149;
emo_death_sound = 540;
ds_list_add(sound_animation_list, 502);
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 322, 714, 516, 70);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2301, 2591, 415, 673);
scr_create_skill_map("Constrict");
scr_create_skill_map("Summon_the_Bloodgorger_Worm");
scr_create_skill_map("Enhanced_Wormrot");
scr_create_skill_map("Tongue_Pull");
scr_create_skill_map("Tongue_Leech");
scr_create_skill_map("Swipe");
scr_create_skill_map("Lacerate");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(1151);
scr_create_skill_passive(6194);
scr_create_skill_passive(1890);
scr_create_skill_passive(9145);
scr_create_skill_passive(6592);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(4, 5, choose("Amulet")), x, y, 33);
};
