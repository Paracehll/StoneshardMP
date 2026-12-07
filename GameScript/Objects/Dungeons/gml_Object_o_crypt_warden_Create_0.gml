event_inherited();
shadow_spr = 1982;
shadow_spr_shift = [0, 1];
is_hero = true;
scr_param("Crypt Warden");
scr_create_skill_map("Onslaught");
scr_create_skill_map("Knockout");
scr_create_skill_map("Baleful_Glow");
scr_create_skill_map("Sigil_Of_Binding");
scr_create_skill_map("Death_Touch");
scr_create_skill_map("Sign_of_Darkness");
scr_create_skill_map("Curse_of_Weakness");
scr_create_skill_map("Dark_Blessing");
scr_create_skill_passive(4841);
scr_create_skill_passive(2519);

loot_script = function()
{
    scr_loot(choose(2286, 5730, 1292, 4457, 3617), x, y, 100);
    scr_loot(choose(2286, 5730, 1292, 4457, 3617), x, y, 50);
    scr_weapon_loot(scr_find_weapon_params(2, 4, "Ring"), x, y, 5);
    scr_weapon_loot(scr_find_weapon_params(2, 4, "Amulet"), x, y, 5);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
    {
        if (scr_chance_value(0.75 * ArmorDurability, choose(1, 2)))
            scr_loot(choose(307), x, y, 100);
    }
};
