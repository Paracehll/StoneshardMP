event_inherited();
is_necromancer = true;
isIdleAnimation = true;
image_speed = 1;
scr_onUnitEffectCreate(id, 8488, 0, 0, 0, true);
alert_snd = choose(2380, 657, 2452, 328);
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
scr_param("Wraithbinder");
scr_create_skill_map("Elder_Ritual_of_Resurrection");
scr_create_skill_map("Dark_Ressurection");
scr_create_skill_map("Wraith_Summoning");
scr_create_skill_map("Darkbolt");
scr_create_skill_map("Curse_of_Weakness");
scr_create_skill_map("Curse");
scr_create_skill_map("Deadly_Premonition");
scr_create_skill_map("Dark_Blessing");
scr_create_skill_map("Essence_Leech");
scr_create_skill_map("Sigil_Of_Binding");
ds_list_add(cought_list, 1252, 1253, 1254, 1255);

loot_script = function()
{
    scr_loot(4439, x, y, 66);
    scr_loot(scr_get_scroll(true), x, y, 75);
    scr_weapon_loot(scr_find_weapon_params(4, 5, "Ring"), x, y, 25);
    scr_weapon_loot(scr_find_weapon_params(4, 5, "Ring"), x, y, 25);
    scr_weapon_loot(scr_find_weapon_params(4, 5, "Amulet"), x, y, 33);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2864), x, y, 0.75 * ArmorDurability);
};
