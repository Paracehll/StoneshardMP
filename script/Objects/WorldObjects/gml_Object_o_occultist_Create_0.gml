scr_enemy_choose_sprite([7840, 7843]);
event_inherited();
is_necromancer = true;
spr = sprite_index;
scr_set_hl();
default_sprite = spr;
suspicious_voice_tag = "";
hostile_voice_tag = "hostileNecromancer";
attack_voice_tag = "attackNecromancer";
skill_voice_tag = "";
dead_voice_tag = "";
movement_voice_tag = "";
injury_voice_tag = "";
idle_undead_speech = "";
scr_param("Occultist");
scr_create_skill_map("Darkbolt");
scr_create_skill_map("Curse");
scr_create_skill_map("Double_Jab");
ds_list_add(cought_list, 1252, 1253, 1254, 1255);
alert_snd = choose(2380, 657, 2452, 328);

loot_script = function()
{
    var range = irandom_range(33, 75);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 2, "dagger"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 2, "Ring"), x, y, 15);
    
    if (scr_chance_value(75))
        scr_weapon_loot(scr_find_weapon_params(1, 2, "Amulet"), x, y, 15);
    else
        scr_weapon_loot("Hexer Talisman", x, y, 5);
    
    scr_loot(4439, x, y, 10);
    scr_loot(scr_get_scroll(true), x, y, 10);
    scr_loot(choose(4375), x, y, 15);
    scr_loot(choose(4377), x, y, 5);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2864), x, y, 0.75 * ArmorDurability);
};
