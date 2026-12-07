event_inherited();

if (can_drop_loot && is_full_destroy)
{
    scr_weapon_loot(scr_find_weapon_params(4, 5, "Ring"), x, y, 50, choose(UnknownEnum.Value_5, UnknownEnum.Value_3));
    scr_weapon_loot(scr_find_weapon_params(4, 5, "Amulet"), x, y, 50, choose(UnknownEnum.Value_5, UnknownEnum.Value_3));
}

enum UnknownEnum
{
    Value_3 = 3,
    Value_5 = 5
}
