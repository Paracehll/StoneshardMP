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
scr_param("Archivist");
alert_snd = choose(2380, 657, 2452, 328);
scr_create_skill_map("Darkbolt");
scr_create_skill_map("Death_Touch");
scr_create_skill_map("Sign_of_Darkness");
scr_create_skill_map("Curse");
scr_create_skill_map("Seal_of_Power");
ds_list_add(cought_list, 1252, 1253, 1254, 1255);

loot_script = function()
{
    scr_loot(choose(4439, scr_get_scroll(true)), x, y, 15);
    scr_loot(choose(4835), x, y, 33);
    scr_loot(choose(4256), x, y, 15);
    scr_loot(choose(2322, 2957, 1187), x, y, 20);
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Ring"), x, y, 15);
    
    if (scr_chance_value(75))
        scr_weapon_loot(scr_find_weapon_params(2, 2, "Amulet"), x, y, 15);
    else
        scr_weapon_loot("Hexer Talisman", x, y, 15);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2864), x, y, 0.75 * ArmorDurability);
};
