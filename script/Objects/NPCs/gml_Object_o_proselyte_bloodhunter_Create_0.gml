event_inherited();
scr_param("Proselyte Bloodhunter");
critDeathAnimationFraction = "";
shadow_spr = 9502;
shadow_spr_shift = [0, 1];
wicked_hunt_use_count = 0;
scr_create_skill_map("Wicked_Hunt");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_map("Swipe");
scr_create_skill_map("Backwards_Dash");
scr_create_skill_map("Dash");
scr_create_skill_map("Sudden_Strike");
scr_create_skill_map("Adrenaline_Rush");
scr_create_skill_passive(4208);
scr_create_skill_passive(3612);
scr_create_skill_passive(438);
scr_create_skill_passive(168);
scr_create_skill_passive(6594);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(3, 4, choose("Amulet")), x, y, 6);
};
