event_inherited();
is_hero = true;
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
scr_param("Revenant");
scr_create_skill_map("Riposte");
scr_create_skill_map("Feint_Swing");
scr_create_skill_map("Brace_For_Impact");
scr_create_skill_map("Seal_of_Reflection");
scr_create_skill_map("Seal_of_Power");
scr_create_skill_map("Against_the_Odds");
scr_create_skill_map("Darkbolt");
scr_create_skill_map("Curse");
scr_create_skill_map("Death_Touch");
scr_create_skill_passive(6592);
scr_create_skill_passive(6512);
scr_create_skill_passive(1037);
ds_list_add(cought_list, 1252, 1253, 1254, 1255);

loot_script = function()
{
    scr_loot(choose(1404), x, y, 15);
    scr_loot(choose(4381), x, y, 15);
    var range = irandom_range(33, 75);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 5, "2hsword"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 5, "Ring"), x, y, 15);
    scr_weapon_loot(scr_find_weapon_params(3, 5, "Amulet"), x, y, 15);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(3271), x, y, 0.75 * ArmorDurability);
};
