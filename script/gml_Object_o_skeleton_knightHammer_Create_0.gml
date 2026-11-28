event_inherited();
scr_param("Skeleton Knight Hammer");
scr_create_skill_map("Mighty_Swing");
scr_create_skill_map("Unstoppable_Force");
scr_create_skill_map("Mayhem");
scr_create_skill_map("Offensive_Tactics");
scr_create_skill_map("Thirst_for_Battle");
scr_create_skill_map("Active_Defence");
scr_create_skill_passive(6632);
scr_create_skill_passive(6635);
scr_create_skill_passive(6573);
scr_create_skill_passive(6575);

loot_script = function()
{
    var range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 4, "2hmace"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 4, "Ring"), x, y, 5);
    scr_weapon_loot(scr_find_weapon_params(3, 4, "Amulet"), x, y, 5);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(307, 3271, 3364), x, y, 0.75 * ArmorDurability);
};
