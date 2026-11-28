event_inherited();
scr_param("Ghast");
scr_create_skill_map("Death_Touch");
scr_create_skill_map("Dark_Blessing");
scr_create_skill_map("Sigil_Of_Binding");
scr_create_skill_map("Curse_of_Weakness");

loot_script = function()
{
    scr_loot(4439, x, y, 30);
    scr_loot(scr_get_scroll(true), x, y, 50);
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Ring"), x, y, 6);
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Amulet"), x, y, 6);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 2864), x, y, 0.75 * ArmorDurability);
};

alert_snd = choose(1888, 1889, 1890, 1891);
death_sound = choose(1430, 1431, 1432);
emo_death_sound = -4;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 1616, 1617, 1618, 1619);
default_sprite = spr;
suspicious_voice_tag = "";
hostile_voice_tag = "necromancer_alarm";
attack_voice_tag = "";
skill_voice_tag = "";
dead_voice_tag = "";
movement_voice_tag = "";
injury_voice_tag = "";
