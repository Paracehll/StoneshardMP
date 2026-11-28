scr_enemy_choose_sprite([14707, 11041, 8276]);
event_inherited();
scr_param("Proselyte Stonethrower");
critDeathAnimationFraction = "Human";
ammoCount = irandom_range(6, 8);
scr_enemy_range_define();
reload = true;
arrowTypeSprite = 10279;
arrowTypeUsed = 7620;
arrowTypeDrop = 7620;
isSlingman = true;
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
scr_create_skill_map("Double_Jab", UnknownEnum.Value_2);
scr_create_skill_map("Vampiric_Blood", UnknownEnum.Value_2);

loot_script = function()
{
    var range = irandom_range(20, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 1, "sling"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 2, choose("Ring", "Amulet")), x, y, 6);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458), x, y, 9);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 1292, 5730, 3617, 3243), x, y, 9);
    
    if (scr_chance_value(13, 1))
        scr_money_out(1 + irandom(13), x, y);
};

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
