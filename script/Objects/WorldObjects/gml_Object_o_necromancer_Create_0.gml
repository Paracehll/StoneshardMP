event_inherited();
scr_param("Necromancer");
is_necromancer = true;
scr_create_skill_map("Dark_Ressurection");
scr_create_skill_map("Sigil_Of_Binding");
scr_create_skill_map("Essence_Leech");
scr_create_skill_map("Hail_of_Blows");

loot_script = function()
{
    scr_loot(4439, x, y, 15);
    scr_loot(scr_get_scroll(true), x, y, 25);
    scr_loot(choose(4388), x, y, 15);
    scr_loot(choose(4389), x, y, 5);
    var range = irandom_range(33, 75);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "2hStaff"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Ring"), x, y, 15);
    
    if (scr_chance_value(75))
        scr_weapon_loot(scr_find_weapon_params(2, 2, "Amulet"), x, y, 15);
    else
        scr_weapon_loot("Hexer Talisman", x, y, 15);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2864), x, y, 0.75 * ArmorDurability);
};

sprite_index = s_necromancer02;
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
alert_snd = choose(2380, 657, 2452, 328);
ds_list_add(cought_list, 1252, 1253, 1254, 1255);
