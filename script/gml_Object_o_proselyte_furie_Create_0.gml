scr_enemy_choose_sprite([3461, 15330, 15751]);
event_inherited();
scr_param("Proselyte Furie");
critDeathAnimationFraction = "Human";
alert_snd = 254;
emo_death_sound = 284;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 426, 153, 682, 620);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2330, 407, 183, 2412);
scr_create_skill_map("Vengeful_Whiplash");
scr_create_skill_map("Lash_Blessing");
scr_create_skill_map("Bloodletting");
scr_create_skill_map("Scream_of_Doom");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(6194);

loot_script = function()
{
    var range = irandom_range(20, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "dagger"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 9);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458, 4459, 4460), x, y, 9);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 1292, 5730, 3617, 3243, 4326, 2636, 4325, 4327), x, y, 9);
};
