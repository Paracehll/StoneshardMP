event_inherited();
scr_param("Proselyte Anmarrak");
tentacleId = -4;
critDeathAnimationFraction = "";
shadow_spr = 1982;
shadow_spr_shift = [0, 0];
resonanceSprite = 15020;
netSize = "high";
netOffset = [2, -3];
netWaterDeepOffset = [0, 0];
netWaterDeepDrawLimit = undefined;
alert_snd = 2316;
emo_death_sound = 2285;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 2198, 14, 198, 444);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2301, 2591, 415, 673);
scr_create_skill_map("Tentacle_Arm");
scr_create_skill_map("Fling_Away");
scr_create_skill_map("Lacerate");
scr_create_skill_map("Swipe");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(3122);
scr_enemy_create_invisible_consum(413, 100, 1);

loot_script = function()
{
    var range = random_range(20, 60);
    
    with (scr_weapon_loot(choose("Chain"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(4, 4, "Amulet"), x, y, 33);
};

enum UnknownEnum
{
    Value_1 = 1
}
