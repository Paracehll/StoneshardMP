event_inherited();
is_necromancer = true;
scr_param("Ritualist");
scr_create_skill_map("Elder_Ritual_of_Resurrection");
scr_create_skill_map("Dark_Ressurection");
scr_create_skill_map("Darkbolt");
scr_create_skill_map("Curse");
scr_create_skill_map("Curse_of_Weakness");
scr_create_skill_map("Deadly_Premonition");
scr_create_skill_map("Essence_Leech");
scr_create_skill_map("Hail_of_Blows");
scr_create_skill_passive(1415);
scr_create_skill_passive(1037);

loot_script = function()
{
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
    
    scr_loot(4439, x, y, 20);
    scr_loot(scr_get_scroll(true), x, y, 20);
    scr_loot(choose(4388), x, y, 10);
    scr_loot(choose(4389), x, y, 10);
    scr_weapon_loot(scr_find_weapon_params(2, 3, "Ring"), x, y, 15);
    scr_weapon_loot(scr_find_weapon_params(2, 3, "Amulet"), x, y, 15);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2864), x, y, 0.75 * ArmorDurability);
};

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
ds_list_add(cought_list, 1252, 1253, 1254, 1255);
alert_snd = choose(2380, 657, 2452, 328);

enum UnknownEnum
{
    Value_6 = 6
}
