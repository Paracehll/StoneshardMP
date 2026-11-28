event_inherited();
scr_param("Skeleton Monk");
scr_create_skill_map("Darkbolt");

loot_script = function()
{
    scr_loot(scr_get_scroll(true), x, y, 5);
    scr_weapon_loot(scr_find_weapon_params(1, 2, "Ring"), x, y, 5);
    scr_weapon_loot(scr_find_weapon_params(1, 2, "Amulet"), x, y, 5);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320), x, y, 0.75 * ArmorDurability);
};
