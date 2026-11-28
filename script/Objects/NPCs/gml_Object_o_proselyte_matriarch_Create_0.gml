event_inherited();
scr_param("Proselyte Matriarch");
is_female = true;
critDeathAnimationFraction = "";
shadow_spr = 1982;
netSize = "high";
netOffset = [0, -3];
alert_snd = 589;
emo_death_sound = 135;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 489, 2458, 341, 2189);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2330, 407, 183, 2412);
scr_create_skill_map("Bloodletting");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_map("Gaping_Wound");
scr_create_skill_map("Deflect");
scr_create_skill_passive(6434);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(1, 2, choose("Ring", "Amulet")), x, y, 26);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458), x, y, 9);
    scr_loot(choose(2774, 2689, 3034, 4501, 2268, 3242, 4310, 4330, 2286, 1292, 5730, 3617, 3243), x, y, 33);
};
