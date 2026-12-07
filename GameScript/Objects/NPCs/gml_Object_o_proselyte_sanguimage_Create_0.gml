event_inherited();
scr_param("Proselyte Sanguimage");
critDeathAnimationFraction = "";
ds_list_add(cought_list, 1256, 1257, 1258, 1260);
scr_create_skill_map("Summon_Blood_Golem");
scr_create_skill_map("Vampire_Rune");
scr_create_skill_map("Mark_of_the_Feast");
scr_create_skill_map("Sacrificial_blood");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");

loot_script = function()
{
    var range = irandom_range(20, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "2hStaff"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 13);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458, 4459, 4460, 4443), x, y, 9);
    scr_loot(4439, x, y, 9);
    scr_loot(scr_get_scroll(true), x, y, 9);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 5730, 3617, 3243, 4326, 2636, 4325, 4327), x, y, 13);
};
