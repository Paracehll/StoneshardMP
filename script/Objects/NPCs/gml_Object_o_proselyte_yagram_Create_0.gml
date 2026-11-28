scr_enemy_choose_sprite([8240, 2573]);
event_inherited();
scr_param("Proselyte Yagram");
rage_target_effect_id = -4;
scr_create_skill_map("Tremor_Strike");
scr_create_skill_map("Swipe");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_map("Adrenaline_Rush");
scr_create_skill_passive(4810);
scr_create_skill_passive(4208);
scr_create_skill_passive(6580);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(3, 4, choose("Amulet")), x, y, 6);
};

critDeathAnimationFraction = "";
shadow_spr = 1982;
shadow_spr_shift = [0, 1];
netSize = "high";
netOffset = [3, -2];
netWaterDeepOffset = [0, 0];
netWaterDeepDrawLimit = undefined;
