event_inherited();
scr_param("Proselyte Outcast");
critDeathAnimationFraction = "";
shadow_spr = 9849;
shadow_spr_shift = [-1, -1];
suspicious_voice_tag = "";
hostile_voice_tag = "";
attack_voice_tag = "";
skill_voice_tag = "";
dead_voice_tag = "";
injury_voice_tag = "";
can_speak = false;
netSize = "small";
scr_create_skill_map("Bloodletting");
scr_create_skill_map("Vampiric_Blood");

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 3, UnknownEnum.Value_1);
};

enum UnknownEnum
{
    Value_1 = 1
}
