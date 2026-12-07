event_inherited();
target = -4;
scr_perkTriggerAdd(UnknownEnum.Value_0, function()
{
    ds_map_replace(data, "Magic_Power", 2 * min(global.open_weapon_skills, 15));
    ds_map_replace(data, "Weapon_Damage", 2 * min(global.open_spells_sorcery, 15));
    ds_map_replace(data, "Received_XP", 1 * min(global.open_weapon_skills + global.open_spells_sorcery, 15));
    ds_map_replace(data, "max_hp", 2 * min(global.open_utility_skills, 15));
    ds_map_replace(data, "max_mp", 2 * min(global.open_utility_skills, 15));
});

enum UnknownEnum
{
    Value_0
}
