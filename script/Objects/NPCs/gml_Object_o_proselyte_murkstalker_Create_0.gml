scr_enemy_choose_sprite([16416, 8295, 12140]);
event_inherited();
isIdleAnimation = true;
image_speed = 1;
scr_param("Proselyte Murkstalker");
shadow_spr = 9849;
shadow_spr_shift = [0, 1];
scr_onUnitEffectCreate(id, 9645, 1, 0, 0, true);
scr_create_skill_map("Embrace_the_Murk");
scr_create_skill_map("Murkwalk");
scr_create_skill_map("Murk_Strike");
scr_create_skill_map("Sudden_Strike");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(4208);
scr_create_skill_passive(494);
scr_create_skill_passive(6575);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(2, 3, choose("Ring", "Amulet")), x, y, 9);
};
