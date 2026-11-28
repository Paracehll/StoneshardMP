event_inherited();
scr_param("Proselyte Amalgam Winged");
ds_list_add(cought_list, 1256, 1257, 1258, 1260);
scr_create_skill_map("Series_of_Strikes");
scr_create_skill_map("Dash");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(6595);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 3);
};
