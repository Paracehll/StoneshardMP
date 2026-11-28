event_inherited();
scr_param("Proselyte Apostle");
isIdleAnimation = true;
image_speed = 1;
critDeathAnimationFraction = "";
shadow_spr = 1982;
shadow_spr_shift = [0, 1];
resonanceSprite = 15020;
depth_add = 11;
netSize = "high";
netOffset = [0, -4];
netWaterDeepOffset = [0, 0];
netWaterDeepDrawLimit = undefined;
alert_snd = 2401;
emo_death_sound = 385;
ds_list_add(sound_animation_list, 1099);
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 2492, 636, 1880, 235);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2301, 2591, 415, 673);
scr_create_skill_map("Unholy_Communion");
scr_create_skill_map("Blasphemous_Mass");
scr_create_skill_map("Come_My_Fanatics");
scr_create_skill_map("Deny_the_Gift");
scr_create_skill_map("Vampiric_Rune");
scr_create_skill_map("Sacrificial_blood");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_map("Swipe");
scr_create_skill_passive(1890);
scr_create_skill_passive(9234);
scr_create_skill_passive(1415);
scr_create_skill_passive(3555);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    if (scr_chance_value(6))
    {
        with (scr_weapon_loot("Occult Cloak", x, y, 100, UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", range);
    }
    
    scr_weapon_loot(scr_find_weapon_params(4, 5, choose("Ring", "Amulet")), x, y, 33);
    scr_loot(choose(4440), x, y, 1);
    scr_loot(4439, x, y, 13);
    scr_loot(scr_get_scroll(true), x, y, 26);
    scr_loot(choose(2774, 2689, 3034, 3242, 4310, 4330, 2286, 5730, 3617, 3243, 4326, 2636, 4325, 4327, 5118, 2426, 5449, 4457, 4348, 4338), x, y, 33);
};

enum UnknownEnum
{
    Value_6 = 6
}
