event_inherited();
scr_param("Proselyte Nakkatar");
isIdleAnimation = true;
image_speed = 1;
critDeathAnimationFraction = "";
shadow_spr = 1982;
shadow_spr_shift = [0, 3];
resonanceSprite = 15020;
netSize = "high";
netOffset = [0, -4];
netWaterDeepOffset = [0, 0];
netWaterDeepDrawLimit = undefined;
alert_snd = 387;
emo_death_sound = 215;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 178, 716, 2248, 2174);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2301, 2591, 415, 673);
scr_create_skill_map("Ripper_Claws");
scr_create_skill_map("Embrace_the_Murk");
scr_create_skill_map("Murkwalk");
scr_create_skill_map("Murk_Strike");
scr_create_skill_map("Symphony_of_Pain");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_map("Life_Leech");
scr_create_skill_passive(1289);
scr_create_skill_passive(3692);
scr_create_skill_passive(6580);
scr_create_skill_passive(2288);
scr_create_skill_passive(3612);
scr_create_skill_passive(4208);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    if (scr_chance_value(6))
    {
        with (scr_weapon_loot("Occult Cloak", x, y, 100, UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", range);
    }
    
    scr_weapon_loot(scr_find_weapon_params(4, 5, choose("Ring", "Amulet")), x, y, 33);
    scr_loot(choose(4440), x, y, 1);
    scr_loot(choose(2774, 2689, 3034, 3242, 4310, 4330, 2286, 5730, 3617, 3243, 4326, 2636, 4325, 4327, 5118, 2426, 5449, 4457, 4348, 4338), x, y, 33);
};

enum UnknownEnum
{
    Value_6 = 6
}
