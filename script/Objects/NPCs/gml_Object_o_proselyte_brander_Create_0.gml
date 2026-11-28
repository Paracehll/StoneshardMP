event_inherited();
scr_param("Proselyte Brander");
is_unit_lighting = true;
critDeathAnimationFraction = "";
isIdleAnimation = true;
image_speed = 1;
shadow_spr = 1982;
shadow_spr_shift = [0, 0];
resonanceSprite = 15020;
netSize = "high";
netOffset = [2, -4];
netWaterDeepOffset = [0, 0];
netWaterDeepDrawLimit = undefined;
alert_snd = 1717;
emo_death_sound = 422;
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 299, 2334, 396, 2281);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 2301, 2591, 415, 673);
scr_onUnitEffectCreate(id, 823, -58);
var _light_effect = scr_onUnitEffectCreate(id, 513, -1, -24, 0);
_light_effect.light.light_radius = 2;
_light_effect = scr_onUnitEffectCreate(id, 2855, -1, -14, -29);
_light_effect.light.is_light_to_remove_from_array = true;
_light_effect = scr_onUnitEffectCreate(id, 2855, -1, 17, -34);
_light_effect.light.is_light_to_remove_from_array = true;
scr_create_skill_map("Brand_of_Anguish");
scr_create_skill_map("Coals_and_Embers");
scr_create_skill_map("Burning_Offering");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(6592);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 33);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4330, 2286, 1292, 5730, 3243, 2636, 4326, 4325, 4327), x, y, 9);
};
