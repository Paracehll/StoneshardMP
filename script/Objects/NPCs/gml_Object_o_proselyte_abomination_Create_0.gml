event_inherited();
scr_param("Proselyte Abomination");
critDeathAnimationFraction = "";
shadow_spr = 9849;
shadow_spr_shift = [0, 2];
can_speak = false;
netSize = "high";
alert_snd = 2370;
emo_death_sound = 2181;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 898, 909, 1165, 670);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2301, 2591, 415, 673);
scr_create_skill_map("Swipe");
scr_create_skill_map("Lacerate");
scr_create_skill_map("Vampiric_Blood");

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 6);
};
