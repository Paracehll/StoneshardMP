event_inherited();
isIdleAnimation = true;
image_speed = 1;
tongue_yshift = 6;
scr_param("Proselyte Amalgam Tongue");
alert_snd = 2317;
emo_death_sound = 2556;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 514, 2266, 374, 366);
ds_list_add(cought_list, 1256, 1257, 1258, 1260);
scr_create_skill_map("Tongue_Leech");
scr_create_skill_map("Dash");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(6594);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 3);
};
