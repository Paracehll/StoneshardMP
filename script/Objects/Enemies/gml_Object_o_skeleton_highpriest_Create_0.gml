event_inherited();
scr_param("Skeleton Highpriest");
scr_create_skill_map("Darkbolt");
scr_create_skill_map("Sign_of_Darkness");
scr_create_skill_map("Curse");
scr_create_skill_map("Curse_of_Weakness");
scr_create_skill_map("Seal_of_Power");
scr_create_skill_passive(3555);
scr_create_skill_passive(9234);

loot_script = function()
{
    scr_loot(scr_get_scroll(true), x, y, 15);
    scr_weapon_loot(scr_find_weapon_params(3, 4, "Ring"), x, y, 9);
    scr_weapon_loot(scr_find_weapon_params(3, 4, "Amulet"), x, y, 9);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2864), x, y, 0.75 * ArmorDurability);
};
