event_inherited();
is_necromancer = true;
spr = sprite_index;
scr_set_hl();
default_sprite = spr;
suspicious_voice_tag = "";
skill_voice_tag = "";
dead_voice_tag = "";
movement_voice_tag = "";
injury_voice_tag = "";
hostile_voice_tag = "hostileNecromancer";
attack_voice_tag = "attackNecromancer";
idle_undead_speech = "";
scr_param("Undertaker");
alert_snd = choose(2380, 657, 2452, 328);
scr_create_skill_map("Befoul_the_Remains");
scr_create_skill_map("Dark_Ressurection");
scr_create_skill_map("Deadly_Premonition");
scr_create_skill_map("Essence_Leech");
scr_create_skill_map("Death_Touch");
scr_create_skill_passive(2519);
ds_list_add(cought_list, 1252, 1253, 1254, 1255);

loot_script = function()
{
    scr_loot(4439, x, y, 25);
    scr_loot(scr_get_scroll(true), x, y, 33);
    var range = random_range(33, 75);
    
    if (scr_chance_value(95))
    {
        with (scr_weapon_loot(scr_find_weapon_params(2, 3, "2hStaff"), x, y, 100))
            scr_inv_atr_set("Duration", range);
    }
    else
    {
        with (scr_weapon_loot("Necromancer Staff", x, y, 100, UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", range);
    }
    
    range = random_range(30, 60);
    
    if (scr_chance_value(5))
    {
        with (scr_weapon_loot("Phylactery Talisman", x, y, 100, UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", range);
    }
    
    scr_weapon_loot(scr_find_weapon_params(2, 3, "Ring"), x, y, 25);
    scr_weapon_loot(scr_find_weapon_params(2, 3, "Amulet"), x, y, 25);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2864), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_6 = 6
}
