event_inherited();
scr_param("Desecrator");
is_necromancer = true;
scr_create_skill_map("Darkbolt");
scr_create_skill_map("Befoul_the_Remains");
scr_create_skill_map("Curse");
scr_create_skill_map("Curse_of_Weakness");
scr_create_skill_map("Dark_Ressurection");
scr_create_skill_map("Essence_Leech");
scr_create_skill_map("Death_Touch");
scr_create_skill_passive(2519);
scr_create_skill_passive(9159);
scr_create_skill_passive(1037);

loot_script = function()
{
    scr_loot(4439, x, y, 33);
    scr_loot(scr_get_scroll(true), x, y, 40);
    var range = random_range(33, 75);
    
    if (scr_chance_value(90))
    {
        with (scr_weapon_loot(scr_find_weapon_params(3, 3, "2hStaff"), x, y, 100))
            scr_inv_atr_set("Duration", range);
    }
    else
    {
        with (scr_weapon_loot("Necromancer Staff", x, y, 100, UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", range);
    }
    
    scr_weapon_loot(scr_find_weapon_params(3, 4, "Ring"), x, y, 33);
    scr_weapon_loot(scr_find_weapon_params(3, 4, "Amulet"), x, y, 33);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
    {
        if (scr_chance_value(0.75 * ArmorDurability, 1))
            scr_loot(choose(2864), x, y, 100);
    }
};

spr = sprite_index;
scr_set_hl();
default_sprite = spr;
avatar = 13330;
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
isHadDialog = false;
isStartDialog = false;

if (scr_dialogue_complete("blackTabletDesecrator00"))
    isHadDialog = true;

enum UnknownEnum
{
    Value_6 = 6
}
