scr_enemy_choose_sprite([7682, 7684, 10764]);
event_inherited();
scr_param("Proselyte Immolated");
critDeathAnimationFraction = "Human";
scr_create_skill_passive(6193);
scr_create_skill_passive(9145);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 3, UnknownEnum.Value_1);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458), x, y, 6);
    scr_loot(choose(2774, 2689, 4330), x, y, 6);
    scr_loot(choose(4501, 2268), x, y, 20);
};

enum UnknownEnum
{
    Value_1 = 1
}
