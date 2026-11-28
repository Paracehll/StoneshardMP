event_inherited();
scr_param("Skeleton Priest");
scr_create_skill_map("Darkbolt");
scr_create_skill_map("Sign_of_Darkness");
scr_create_skill_map("Seal_of_Power");
scr_create_skill_passive(3555);

loot_script = function()
{
    scr_loot(scr_get_scroll(true), x, y, 10);
    scr_weapon_loot(scr_find_weapon_params(3, 3, "Ring"), x, y, 7);
    scr_weapon_loot(scr_find_weapon_params(3, 3, "Amulet"), x, y, 7);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2864), x, y, 0.75 * ArmorDurability);
};
