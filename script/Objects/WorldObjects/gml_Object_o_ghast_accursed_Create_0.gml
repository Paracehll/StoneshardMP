event_inherited();
scr_param("Accursed Ghast");
scr_create_skill_map("Soul_Sacrifice");
scr_create_skill_map("Death_Touch");
scr_create_skill_map("Dark_Blessing");
scr_create_skill_map("Sigil_Of_Binding");
scr_create_skill_map("Curse_of_Weakness");
scr_create_skill_map("Essence_Leech");
scr_create_skill_passive(1415);

loot_script = function()
{
    scr_loot(4439, x, y, 30);
    scr_loot(scr_get_scroll(true), x, y, 50);
    scr_weapon_loot(scr_find_weapon_params(2, 3, "Ring"), x, y, 8);
    scr_weapon_loot(scr_find_weapon_params(2, 3, "Amulet"), x, y, 8);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 2864), x, y, 0.75 * ArmorDurability);
};

default_sprite = spr;
suspicious_voice_tag = "";
hostile_voice_tag = "necromancer_alarm";
attack_voice_tag = "";
skill_voice_tag = "";
dead_voice_tag = "";
movement_voice_tag = "";
injury_voice_tag = "";
alert_snd = choose(1888, 1889, 1890, 1891);
death_sound = choose(1430, 1431, 1432);
emo_death_sound = -4;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 1616, 1617, 1618, 1619);
