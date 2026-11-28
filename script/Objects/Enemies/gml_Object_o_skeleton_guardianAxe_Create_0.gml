event_inherited();
scr_param("Skeleton Guardian Axe");
scr_create_skill_map("Wide_Cut");
scr_create_skill_map("Dismember");
scr_create_skill_map("Against_the_Odds");
scr_create_skill_map("Unyielding_Defence");
scr_create_skill_map("Brace_For_Impact");
scr_create_skill_passive(6646);
scr_create_skill_passive(595);
scr_create_skill_passive(6573);
scr_create_skill_passive(6580);
scr_create_skill_passive(6574);

loot_script = function()
{
    var range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 4, "2haxe"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 4, "Ring"), x, y, 5);
    scr_weapon_loot(scr_find_weapon_params(3, 4, "Amulet"), x, y, 5);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(307, 3271, 3364, 3694, 8741), x, y, 0.75 * ArmorDurability);
};
