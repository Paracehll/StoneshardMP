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
scr_param("Mortician");
alert_snd = choose(2380, 657, 2452, 328);
scr_create_skill_map("Befoul_the_Remains");
scr_create_skill_map("Dark_Ressurection");
scr_create_skill_map("Elder_Ritual_of_Resurrection");
scr_create_skill_map("Deadly_Premonition");
scr_create_skill_map("Essence_Leech");
scr_create_skill_map("Death_Touch");
scr_create_skill_map("Sigil_Of_Binding");
scr_create_skill_passive(2519);
scr_create_skill_passive(9159);
ds_list_add(cought_list, 1252, 1253, 1254, 1255);

loot_script = function()
{
    scr_loot(4439, x, y, 33);
    scr_loot(scr_get_scroll(true), x, y, 40);
    scr_weapon_loot(scr_find_weapon_params(2, 3, "Ring"), x, y, 33);
    scr_weapon_loot(scr_find_weapon_params(2, 3, "Amulet"), x, y, 33);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
    {
        if (scr_chance_value(0.75 * ArmorDurability, 1))
            scr_loot(choose(2864), x, y, 100);
    }
};
