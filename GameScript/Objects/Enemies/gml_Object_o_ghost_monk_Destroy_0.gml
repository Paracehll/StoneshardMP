event_inherited();

if (is_full_destroy && can_drop_loot)
    scr_weapon_loot(scr_find_weapon_params(1, 3, "Ring"), x, y, 15, choose(UnknownEnum.Value_5, UnknownEnum.Value_3));

enum UnknownEnum
{
    Value_3 = 3,
    Value_5 = 5
}
