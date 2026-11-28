event_inherited();
scr_param("Proselyte Juggernaut");
critDeathAnimationFraction = "";
shadow_spr = 1982;
shadow_spr_shift = [0, 0];
resonanceSprite = 15020;
netSize = "high";
netOffset = [0, -4];
netWaterDeepOffset = [0, 0];
netWaterDeepDrawLimit = undefined;
alert_snd = 2223;
emo_death_sound = 512;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 257, 386, 2549, 2280);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2301, 2591, 415, 673);
scr_create_skill_map("Grimace_of_Terror");
scr_create_skill_map("Destructive_Force");
scr_create_skill_map("Herald_of_Ruination");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(6580);

loot_script = function()
{
    var range = random_range(20, 60);
    
    with (scr_weapon_loot(choose("Chain"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(4, 4, "Amulet"), x, y, 33);
};

enum UnknownEnum
{
    Value_1 = 1
}
