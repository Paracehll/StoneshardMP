event_inherited();
scr_param("Proselyte Admonisher");
critDeathAnimationFraction = "";
isIdleAnimation = true;
image_speed = 1;
shadow_spr = 9849;
shadow_spr_shift = [0, 0];
resonanceSprite = 15020;
netSize = "high";
netOffset = [2, -4];
netWaterDeepOffset = [0, 0];
netWaterDeepDrawLimit = undefined;
alert_snd = 326;
emo_death_sound = 2426;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 593, 2169, 430, 391);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2301, 2591, 415, 673);
scr_create_skill_map("Confess");
scr_create_skill_map("Burdened_by_Sin");
scr_create_skill_map("Vampire_Rune");
scr_create_skill_map("Sacrificial_blood");
scr_create_skill_map("Curse_of_Weakness");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");

loot_script = function()
{
    var range = irandom_range(20, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "2hStaff"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 3, choose("Ring", "Amulet")), x, y, 33);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458, 4459, 4460, 4443), x, y, 9);
    scr_loot(4439, x, y, 26);
    scr_loot(scr_get_scroll(true), x, y, 26);
    scr_loot(choose(2774, 2689, 3034, 2286, 5730, 3617, 3243, 4326, 2636, 4325, 4327, 5118, 2426, 5449, 4457), x, y, 33);
};
