scr_enemy_choose_sprite([7658, 7661, 7664]);
event_inherited();
scr_param("Proselyte Flagellant");
critDeathAnimationFraction = "Human";
scr_create_skill_map("Lash_Blessing");
scr_create_skill_map("Bloodletting");
scr_create_skill_passive(6194);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 3, UnknownEnum.Value_1);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458), x, y, 12);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4330), x, y, 6);
};

enum UnknownEnum
{
    Value_1 = 1
}
