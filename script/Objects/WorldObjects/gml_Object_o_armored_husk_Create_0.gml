event_inherited();
is_hero = true;
scr_param("Armored Husk");
scr_create_skill_map("Mighty_Swing");
scr_create_skill_map("Brace_For_Impact");
scr_create_skill_passive(2101);
scr_create_skill_passive(2218);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(2, 3, "Amulet"), x, y, 25);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(7959, 3271, 3364), x, y, 0.75 * ArmorDurability);
    
    var range = random_range(30, 60);
    
    if (scr_chance_value(5))
    {
        with (scr_weapon_loot("Phylactery Talisman", x, y, 100, UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", range);
    }
};

enum UnknownEnum
{
    Value_6 = 6
}
