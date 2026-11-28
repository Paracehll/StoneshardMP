event_inherited();
shadow_spr_shift = [1, 0];
scr_param("Proselyte Disciple Staff");
critDeathAnimationFraction = "Human";
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Step_Aside");

loot_script = function()
{
    var range = irandom_range(25, 55);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 1, "2hStaff"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 3, UnknownEnum.Value_1);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458), x, y, 7);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4330), x, y, 7);
    
    if (scr_chance_value(13, 1))
        scr_money_out(1 + irandom(13), x, y);
};

enum UnknownEnum
{
    Value_1 = 1
}
