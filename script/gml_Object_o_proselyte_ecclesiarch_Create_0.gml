scr_enemy_choose_sprite([12837, 13329]);
event_inherited();
shadow_spr_shift = [0, 2];
scr_param("Proselyte Ecclesiarch");
scr_create_skill_map("Apocalyptic_Sermon");
scr_create_skill_map("Boiling_Blood");
scr_create_skill_map("Summon_Blood_Golem");
scr_create_skill_map("Vampire_Rune");
scr_create_skill_map("Mark_of_the_Feast");
scr_create_skill_map("Sacrificial_blood");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(3471);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    if (scr_chance_value(1))
    {
        with (scr_weapon_loot("Occult Cloak", x, y, 100, UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", range);
    }
    
    scr_weapon_loot(scr_find_weapon_params(3, 3, choose("Ring", "Amulet")), x, y, 13);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458, 4459, 4460, 4443), x, y, 6);
    scr_loot(4439, x, y, 13);
    scr_loot(scr_get_scroll(true), x, y, 13);
    scr_loot(2774, x, y, 100);
    scr_loot(choose(2774, 2689, 3034, 3242, 4310, 4330, 2286, 5730, 3617, 3243, 4326, 2636, 4325, 4327, 5118, 2426, 5449, 4457), x, y, 13);
};

enum UnknownEnum
{
    Value_6 = 6
}
