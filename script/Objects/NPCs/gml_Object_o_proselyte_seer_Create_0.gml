event_inherited();
scr_param("Proselyte Seer");
critDeathAnimationFraction = "Human";
__dsDebuggerListClear(weapon_impact);
shadow_spr = 9849;
shadow_spr_shift = [0, 1];
netSize = "high";
alert_snd = 638;
emo_death_sound = 11;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 2485, 600, 2496, 634);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2301, 2591, 415, 673);
scr_create_skill_map("Vampire_Rune");
scr_create_skill_map("Curse_of_Weakness");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Sacrificial_blood");
scr_create_skill_map("Vampiric_Blood");

loot_script = function()
{
    scr_loot(4439, x, y, 15);
    scr_loot(scr_get_scroll(true), x, y, 33);
    scr_weapon_loot(scr_find_weapon_params(1, 2, "Ring"), x, y, 15);
    scr_weapon_loot(scr_find_weapon_params(1, 2, "Amulet"), x, y, 15);
};
