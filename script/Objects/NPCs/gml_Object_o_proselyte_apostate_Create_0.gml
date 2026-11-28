event_inherited();
scr_param("Proselyte Apostate");
__dsDebuggerListClear(weapon_impact);
shadow_spr = 9849;
shadow_spr_shift = [0, 1];
netSize = "high";
critDeathAnimationFraction = "Human";
alert_snd = 2220;
emo_death_sound = 597;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 213, 436, 451, 674);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2301, 2591, 415, 673);
scr_create_skill_map("Curse_of_Weakness");
scr_create_skill_map("Mark_of_the_Feast");
scr_create_skill_map("Life_Leech");

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 26);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458), x, y, 13);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4330), x, y, 33);
    
    if (scr_chance_value(26, 1))
        scr_money_out(1 + irandom(33), x, y);
};
