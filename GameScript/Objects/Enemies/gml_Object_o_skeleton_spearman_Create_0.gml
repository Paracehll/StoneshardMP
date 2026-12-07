event_inherited();
scr_param("Skeleton Spearman");
max_range = range;
scr_create_skill_map("Piercing_Lunge");

loot_script = function()
{
    var range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 2, "spear"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 2, "Ring"), x, y, 2);
    scr_weapon_loot(scr_find_weapon_params(1, 2, "Amulet"), x, y, 2);
};
