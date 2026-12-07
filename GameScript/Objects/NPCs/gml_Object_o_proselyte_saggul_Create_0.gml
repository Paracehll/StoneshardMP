event_inherited();
scr_param("Proselyte Saggul");
critDeathAnimationFraction = "";
shadow_spr = 1982;
shadow_spr_shift = [1, 1];
image_speed = 1;
netSize = "high";
netOffset = [0, 0];
netWaterDeepOffset = [0, 0];
netWaterDeepDrawLimit = undefined;
scr_create_skill_map("Blood_Spit");
scr_create_skill_map("Blister_Burst");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(6594);
scr_create_skill_passive(494);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(2, 3, choose("Ring", "Amulet")), x, y, 6);
};
