event_inherited();
scr_param("Proselyte Convert 2HMace");
critDeathAnimationFraction = "Human";
scr_create_skill_map("Mighty_Swing");

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 3, UnknownEnum.Value_1);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458), x, y, 8);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4330), x, y, 6);
    
    if (scr_chance_value(9, 1))
        scr_money_out(1 + irandom(6), x, y);
};

enum UnknownEnum
{
    Value_1 = 1
}
