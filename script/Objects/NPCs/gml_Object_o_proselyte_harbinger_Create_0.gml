scr_enemy_choose_sprite([7686, 7688, 7690]);
event_inherited();
scr_param("Proselyte Harbinger");
critDeathAnimationFraction = "Human";
scr_create_skill_map("Scream_of_Doom");
scr_create_skill_map("Life_Leech");
alert_snd = 117;
emo_death_sound = 221;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 703, 2390, 542, 503);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2330, 407, 183, 2412);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 6, UnknownEnum.Value_1);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458), x, y, 6);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 4503, 4490, 4330, 3233), x, y, 6);
    
    if (scr_chance_value(9, 1))
        scr_money_out(1 + irandom(6), x, y);
};

enum UnknownEnum
{
    Value_1 = 1
}
